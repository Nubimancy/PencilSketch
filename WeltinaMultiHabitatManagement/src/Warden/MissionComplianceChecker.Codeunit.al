namespace Nubimancy.MultiHabitat.Warden;

codeunit 58003 "Mission Compliance Checker"
{
    /// Validates mission outcomes against sustainability quotas and ethics standards.
    /// Returns true if the mission is compliant.
    procedure ValidateMissionCompliance(MissionNo: Code[20]): Boolean
    var
        WardenMission: Record "Warden Mission";
        MissionNotExistErr: Label 'Mission %1 does not exist.', Comment = '%1 = Mission No.';
        ErrorInfo: ErrorInfo;
    begin
        if not WardenMission.Get(MissionNo) then begin
            ErrorInfo.Title := 'Mission Not Found';
            ErrorInfo.Message := StrSubstNo(MissionNotExistErr, MissionNo);
            ErrorInfo.AddAction('Open Mission List', Codeunit::"Mission Compliance Checker", 'OpenMissionList');
            Error(ErrorInfo);
        end;

        if WardenMission."Mission Type" = WardenMission."Mission Type"::Collection then
            exit(ValidateCollectionCompliance(WardenMission));

        // Non-collection missions pass compliance by default
        WardenMission."Compliance Validated" := true;
        WardenMission."Compliance Notes" := 'Non-collection mission: compliance approved.';
        WardenMission.Modify();
        exit(true);
    end;

    /// Validates collection missions against sustainability quotas.
    local procedure ValidateCollectionCompliance(var WardenMission: Record "Warden Mission"): Boolean
    var
        CurrentUsage: Integer;
        QuotaLimit: Integer;
        PlannedTotal: Integer;
    begin
        // Integration point: reads sustainability quotas from Patron Auction PTE.
        // Placeholder values for cross-PTE integration.
        QuotaLimit := GetQuotaLimit(WardenMission."Collection Target");
        CurrentUsage := GetCurrentQuotaUsage(WardenMission."Collection Target");
        PlannedTotal := CurrentUsage + WardenMission."Planned Quantity";

        if PlannedTotal > QuotaLimit then begin
            WardenMission."Compliance Validated" := false;
            WardenMission."Compliance Notes" :=
                StrSubstNo('Mission exceeds %1 harvesting quota: planned %2 + current %3 = %4/%5 in period.',
                    WardenMission."Collection Target",
                    WardenMission."Planned Quantity",
                    CurrentUsage,
                    PlannedTotal,
                    QuotaLimit);
            WardenMission.Modify();
            exit(false);
        end;

        WardenMission."Compliance Validated" := true;
        if PlannedTotal = QuotaLimit then
            WardenMission."Compliance Notes" :=
                StrSubstNo('Quota status: NearLimit after mission (%1/%2 used).', PlannedTotal, QuotaLimit)
        else
            WardenMission."Compliance Notes" :=
                StrSubstNo('Quota status: %1/%2 used after mission.', PlannedTotal, QuotaLimit);
        WardenMission.Modify();
        exit(true);
    end;

    /// Returns the quota limit for a given collection target.
    /// Integration point for Patron Auction PTE sustainability quotas.
    local procedure GetQuotaLimit(CollectionTarget: Text[100]): Integer
    begin
        // Placeholder: returns default quota. Will integrate with Patron Auction HarvestingQuota.
        exit(10);
    end;

    /// Returns current quota usage for a given collection target in the current period.
    local procedure GetCurrentQuotaUsage(CollectionTarget: Text[100]): Integer
    var
        WardenMission: Record "Warden Mission";
        TotalUsage: Integer;
    begin
        WardenMission.SetRange("Collection Target", CollectionTarget);
        WardenMission.SetRange("Mission Status", WardenMission."Mission Status"::Completed);
        WardenMission.SetFilter("Actual End Date", '%1..%2', CalcDate('<-CM>', Today()), Today());
        WardenMission.SetLoadFields("Actual Quantity");
        if WardenMission.FindSet() then
            repeat
                TotalUsage += WardenMission."Actual Quantity";
            until WardenMission.Next() = 0;
        exit(TotalUsage);
    end;

    /// Creates a performance record from a completed mission.
    procedure CreatePerformanceRecord(MissionNo: Code[20])
    var
        WardenMission: Record "Warden Mission";
        PerformanceRecord: Record "Warden Performance Record";
    begin
        if not WardenMission.Get(MissionNo) then
            exit;

        PerformanceRecord.Init();
        PerformanceRecord."Warden Code" := WardenMission."Assigned Warden Code";
        PerformanceRecord."Warden Name" := WardenMission."Assigned Warden Name";
        PerformanceRecord."Mission No." := MissionNo;
        PerformanceRecord."Mission Date" := WardenMission."Actual End Date";
        PerformanceRecord."Territory Code" := WardenMission."Territory Code";
        PerformanceRecord."Ethical Compliance Score" := WardenMission."Ethical Compliance Score";
        PerformanceRecord."Compliance Fully Met" := WardenMission."Compliance Validated";

        case WardenMission."Mission Status" of
            WardenMission."Mission Status"::Completed:
                if WardenMission."Actual Quantity" >= WardenMission."Planned Quantity" then
                    PerformanceRecord.Outcome := PerformanceRecord.Outcome::Successful
                else
                    PerformanceRecord.Outcome := PerformanceRecord.Outcome::"Partial Success";
            WardenMission."Mission Status"::Aborted:
                PerformanceRecord.Outcome := PerformanceRecord.Outcome::Aborted;
        end;

        if WardenMission."Safety Incidents" = 0 then
            PerformanceRecord."Safety Record" := PerformanceRecord."Safety Record"::"No Incidents"
        else
            if WardenMission."Safety Incidents" <= 1 then
                PerformanceRecord."Safety Record" := PerformanceRecord."Safety Record"::"Minor Incident"
            else
                PerformanceRecord."Safety Record" := PerformanceRecord."Safety Record"::"Major Incident";

        PerformanceRecord.Insert(true);
    end;
}
