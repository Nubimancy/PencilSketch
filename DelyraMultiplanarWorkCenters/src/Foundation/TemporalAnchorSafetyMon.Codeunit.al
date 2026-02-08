namespace Nubimancy.MultiPlanar.Foundation;

using Delyra.MultiplanarWork;

codeunit 59000 TemporalAnchorSafetyMon.
{
    /// <summary>
    /// Monitors dimensional work center anchor stability and triggers alerts when safety checks are overdue or instability is detected.
    /// </summary>

    procedure RunSafetyCheck(WorkCenterCode: Code[20])
    var
        DimWorkCenter: Record "Dimensional Work Center";
        AnchorStatus: Record "Temporal Anchor Status";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
        TestResult: Enum "Temporal Test Result";
    begin
        IntEvents.OnBeforeRunSafetyCheck(WorkCenterCode, IsHandled);
        if IsHandled then
            exit;

        DimWorkCenter.Get(WorkCenterCode);

        AnchorStatus.Init();
        AnchorStatus."Dimensional Work Center" := WorkCenterCode;
        AnchorStatus."Check Date" := Today();
        AnchorStatus."Check Time" := Time();
        AnchorStatus."Checked By" := CopyStr(UserId(), 1, 50);
        AnchorStatus."Anchor Stable" := true;
        AnchorStatus."Drift Detected" := false;
        AnchorStatus."Drift Magnitude" := 0;
        AnchorStatus."Status After Check" := AnchorStatus."Status After Check"::Operational;
        AnchorStatus."Recalibration Required" := false;
        AnchorStatus.Insert(true);

        DimWorkCenter."Last Safety Check Date" := Today();
        DimWorkCenter."Next Safety Check Date" := CalcDate('<' + Format(DimWorkCenter."Safety Check Interval (Days)") + 'D>', Today());
        DimWorkCenter."Dimensional Status" := DimWorkCenter."Dimensional Status"::Operational;
        DimWorkCenter.Modify(true);

        TestResult := TestResult::Stable;
        IntEvents.OnAfterRunSafetyCheck(WorkCenterCode, TestResult, 0);

        Message(SafetyCheckCompleteLbl, WorkCenterCode);
    end;

    procedure RecordUnstableCheck(WorkCenterCode: Code[20]; DriftMagnitude: Decimal; Notes: Text[250])
    var
        DimWorkCenter: Record "Dimensional Work Center";
        AnchorStatus: Record "Temporal Anchor Status";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeRecordUnstableCheck(WorkCenterCode, DriftMagnitude, IsHandled);
        if IsHandled then
            exit;

        DimWorkCenter.Get(WorkCenterCode);

        AnchorStatus.Init();
        AnchorStatus."Dimensional Work Center" := WorkCenterCode;
        AnchorStatus."Check Date" := Today();
        AnchorStatus."Check Time" := Time();
        AnchorStatus."Checked By" := CopyStr(UserId(), 1, 50);
        AnchorStatus."Anchor Stable" := false;
        AnchorStatus."Drift Detected" := true;
        AnchorStatus."Drift Magnitude" := DriftMagnitude;
        AnchorStatus."Recalibration Required" := true;
        AnchorStatus.Notes := Notes;

        if DriftMagnitude > 0.5 then
            AnchorStatus."Status After Check" := AnchorStatus."Status After Check"::Recalibrating
        else
            AnchorStatus."Status After Check" := AnchorStatus."Status After Check"::"Anchor Check";

        AnchorStatus.Insert(true);

        DimWorkCenter."Last Safety Check Date" := Today();
        DimWorkCenter."Dimensional Status" := AnchorStatus."Status After Check";
        DimWorkCenter.Modify(true);

        IntEvents.OnAfterDetectUnstableAnchor(WorkCenterCode, DriftMagnitude);

        Message(InstabilityDetectedLbl, WorkCenterCode, DriftMagnitude);
    end;

    procedure CheckOverdueWorkCenters()
    var
        DimWorkCenter: Record "Dimensional Work Center";
    begin
        DimWorkCenter.SetFilter("Next Safety Check Date", '<%1', Today());
        DimWorkCenter.SetFilter("Dimensional Status", '%1', DimWorkCenter."Dimensional Status"::Operational);
        DimWorkCenter.SetLoadFields("Dimensional Status", "Next Safety Check Date");
        if DimWorkCenter.FindSet() then
            repeat
                DimWorkCenter."Dimensional Status" := DimWorkCenter."Dimensional Status"::"Anchor Check";
                DimWorkCenter.Modify(true);
            until DimWorkCenter.Next() = 0;
    end;

    procedure IsWorkCenterOperational(WorkCenterCode: Code[20]): Boolean
    var
        DimWorkCenter: Record "Dimensional Work Center";
    begin
        if not DimWorkCenter.Get(WorkCenterCode) then
            exit(false);
        exit(DimWorkCenter."Dimensional Status" = DimWorkCenter."Dimensional Status"::Operational);
    end;

    var
        SafetyCheckCompleteLbl: Label 'Safety check completed for work center %1. Status: Operational.', Comment = '%1 = Work Center Code';
        InstabilityDetectedLbl: Label 'Instability detected for work center %1. Drift magnitude: %2. Recalibration required.', Comment = '%1 = Work Center Code, %2 = Drift Magnitude';
}
