namespace Nubimancy.ArcaneScroll.Climate;

using Bran.ScrollProcessing;
using Nubimancy.ArcaneScroll.Setup;

codeunit 51001 PreservationManager
{
    Caption = 'Preservation Manager';

    var
        ScrollPreservationSetup: Record "Scroll Preservation Setup";
        RenewalAlertMsg: Label 'Preservation renewal recommended within 30 days for item %1 at location %2. Current effectiveness: %3%.', Comment = '%1 = Item No., %2 = Location, %3 = Effectiveness';
        CriticalAlertMsg: Label 'Critical preservation mismatch for item %1 at location %2 - immediate action required. Effectiveness: %3%.', Comment = '%1 = Item No., %2 = Location, %3 = Effectiveness';
        IncompatibleClimateMsg: Label 'Item %1 requires %2 preservation, incompatible with %3 climate (zone %4).', Comment = '%1 = Item No., %2 = Preservation Type, %3 = Climate Type, %4 = Zone Code';

    procedure CalculateEffectiveness(var PreservationEffectiveness: Record "Preservation Effectiveness")
    var
        DaysElapsed: Integer;
        MonthsElapsed: Decimal;
        DegradationRate: Decimal;
        NewEffectiveness: Decimal;
        IntEvents: Codeunit IntegrationEvents;
        CurrentEffectiveness: Decimal;
        IsHandled: Boolean;
    begin
        CurrentEffectiveness := PreservationEffectiveness."Current Effectiveness Pct";
        IntEvents.OnBeforeCalculateEffectiveness(PreservationEffectiveness, CurrentEffectiveness, IsHandled);
        if IsHandled then begin
            PreservationEffectiveness."Current Effectiveness Pct" := CurrentEffectiveness;
            PreservationEffectiveness."Last Calculated Date" := Today();
            PreservationEffectiveness."Preservation Status" := DetermineStatus(CurrentEffectiveness);
            CalculateNextRenewalDate(PreservationEffectiveness);
            PreservationEffectiveness.Modify();
            exit;
        end;

        if PreservationEffectiveness."Spell Applied Date" = 0D then
            exit;

        DaysElapsed := Today() - PreservationEffectiveness."Spell Applied Date";
        MonthsElapsed := DaysElapsed / 30;

        DegradationRate := PreservationEffectiveness."Degradation Rate Applied";
        NewEffectiveness := PreservationEffectiveness."Initial Effectiveness Pct" - (MonthsElapsed * DegradationRate);

        if NewEffectiveness < 0 then
            NewEffectiveness := 0;

        PreservationEffectiveness."Current Effectiveness Pct" := NewEffectiveness;
        PreservationEffectiveness."Last Calculated Date" := Today();
        PreservationEffectiveness."Preservation Status" := DetermineStatus(NewEffectiveness);

        CalculateNextRenewalDate(PreservationEffectiveness);
        PreservationEffectiveness.Modify();

        CurrentEffectiveness := NewEffectiveness;
        IntEvents.OnAfterCalculateEffectiveness(PreservationEffectiveness, CurrentEffectiveness);
    end;

    procedure CalculateAllEffectiveness()
    var
        PreservationEffectiveness: Record "Preservation Effectiveness";
    begin
        if PreservationEffectiveness.FindSet() then
            repeat
                CalculateEffectiveness(PreservationEffectiveness);
            until PreservationEffectiveness.Next() = 0;
    end;

    local procedure DetermineStatus(EffectivenessPct: Decimal): Enum "Preservation Status"
    var
        IntEvents: Codeunit IntegrationEvents;
        Status: Enum "Preservation Status";
        IsHandled: Boolean;
    begin
        Status := "Preservation Status"::Full;
        IntEvents.OnBeforeDeterminePreservationStatus(EffectivenessPct, Status, IsHandled);
        if IsHandled then
            exit(Status);

        ScrollPreservationSetup.GetRecordOnce();
        if EffectivenessPct >= ScrollPreservationSetup."Full Threshold %" then
            exit("Preservation Status"::Full);
        if EffectivenessPct >= ScrollPreservationSetup."Good Threshold %" then
            exit("Preservation Status"::Good);
        if EffectivenessPct >= ScrollPreservationSetup."Degraded Threshold %" then
            exit("Preservation Status"::Degraded);
        if EffectivenessPct > 0 then
            Status := "Preservation Status"::Critical
        else
            Status := "Preservation Status"::Expired;

        IntEvents.OnAfterDeterminePreservationStatus(EffectivenessPct, Status);
        exit(Status);
    end;

    local procedure CalculateNextRenewalDate(var PreservationEffectiveness: Record "Preservation Effectiveness")
    var
        PreservationReq: Record "Preservation Requirement";
        RemainingPct: Decimal;
        MonthsToThreshold: Decimal;
        IntEvents: Codeunit IntegrationEvents;
        RenewalDate: Date;
        IsHandled: Boolean;
    begin
        RenewalDate := 0D;
        IntEvents.OnBeforeCalculateNextRenewalDate(PreservationEffectiveness."Item No.", PreservationEffectiveness."Location Code", RenewalDate, IsHandled);
        if IsHandled then begin
            PreservationEffectiveness."Next Renewal Date" := RenewalDate;
            exit;
        end;

        PreservationReq.SetRange("Item No.", PreservationEffectiveness."Item No.");
        PreservationReq.SetRange("Climate Zone Code", PreservationEffectiveness."Climate Zone Code");
        if not PreservationReq.FindFirst() then
            exit;

        if PreservationEffectiveness."Degradation Rate Applied" <= 0 then
            exit;

        RemainingPct := PreservationEffectiveness."Current Effectiveness Pct" - PreservationReq."Renewal Threshold Pct";
        if RemainingPct <= 0 then begin
            PreservationEffectiveness."Next Renewal Date" := Today();
            exit;
        end;

        MonthsToThreshold := RemainingPct / PreservationEffectiveness."Degradation Rate Applied";
        PreservationEffectiveness."Next Renewal Date" := CalcDate('<' + Format(Round(MonthsToThreshold * 30, 1)) + 'D>', Today());

        RenewalDate := PreservationEffectiveness."Next Renewal Date";
        IntEvents.OnAfterCalculateNextRenewalDate(PreservationEffectiveness."Item No.", PreservationEffectiveness."Location Code", RenewalDate);
        PreservationEffectiveness."Next Renewal Date" := RenewalDate;
    end;

    procedure CheckPreservationAlerts()
    var
        PreservationEffectiveness: Record "Preservation Effectiveness";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
        AlertCount: Integer;
    begin
        IntEvents.OnBeforeCheckPreservationAlerts(IsHandled);
        if IsHandled then
            exit;

        ScrollPreservationSetup.GetRecordOnce();
        AlertCount := 0;
        PreservationEffectiveness.SetFilter("Current Effectiveness Pct", '<%1', ScrollPreservationSetup."Full Threshold %");
        PreservationEffectiveness.SetLoadFields("Current Effectiveness Pct", "Item No.", "Location Code", "Is Climate Compatible");
        if PreservationEffectiveness.FindSet() then
            repeat
                if not PreservationEffectiveness."Is Climate Compatible" then begin
                    Message(CriticalAlertMsg,
                        PreservationEffectiveness."Item No.",
                        PreservationEffectiveness."Location Code",
                        PreservationEffectiveness."Current Effectiveness Pct");
                    AlertCount += 1;
                end else
                    if PreservationEffectiveness."Current Effectiveness Pct" < ScrollPreservationSetup."Alert Threshold %" then begin
                        Message(RenewalAlertMsg,
                            PreservationEffectiveness."Item No.",
                            PreservationEffectiveness."Location Code",
                            PreservationEffectiveness."Current Effectiveness Pct");
                        AlertCount += 1;
                    end;
            until PreservationEffectiveness.Next() = 0;

        IntEvents.OnAfterCheckPreservationAlerts(AlertCount);
    end;

    procedure CalculateMonthlyPreservationCost(ItemNo: Code[20]): Decimal
    var
        PreservationEffectiveness: Record "Preservation Effectiveness";
        PreservationReq: Record "Preservation Requirement";
        TotalCost: Decimal;
    begin
        PreservationEffectiveness.SetRange("Item No.", ItemNo);
        PreservationEffectiveness.SetLoadFields("Item No.", "Climate Zone Code", Quantity);
        if PreservationEffectiveness.FindSet() then
            repeat
                PreservationReq.SetRange("Item No.", ItemNo);
                PreservationReq.SetRange("Climate Zone Code", PreservationEffectiveness."Climate Zone Code");
                if PreservationReq.FindFirst() then
                    TotalCost += PreservationReq."Material Cost Per Unit" * PreservationEffectiveness.Quantity;
            until PreservationEffectiveness.Next() = 0;

        exit(TotalCost);
    end;

    procedure ApplyPreservationSpell(ItemNo: Code[20]; LocationCode: Code[10]; PreservationType: Enum "Preservation Type"; Qty: Decimal)
    var
        PreservationEffectiveness: Record "Preservation Effectiveness";
        PreservationReq: Record "Preservation Requirement";
        ClimateZoneCode: Code[20];
        DegradationRate: Decimal;
        IsCompatible: Boolean;
    begin
        ClimateZoneCode := GetLocationClimateZone(LocationCode);

        PreservationReq.SetRange("Item No.", ItemNo);
        PreservationReq.SetRange("Climate Zone Code", ClimateZoneCode);
        if PreservationReq.FindFirst() then begin
            IsCompatible := PreservationReq."Is Compatible";
            if IsCompatible then
                DegradationRate := PreservationReq."Degradation Rate Per Month"
            else
                DegradationRate := PreservationReq."Incompatible Degradation Rate";
        end else begin
            IsCompatible := true;
            DegradationRate := 2; // default 2% per month
        end;

        PreservationEffectiveness.Init();
        PreservationEffectiveness."Item No." := ItemNo;
        PreservationEffectiveness."Location Code" := LocationCode;
        PreservationEffectiveness."Preservation Type" := PreservationType;
        PreservationEffectiveness."Spell Applied Date" := Today();
        PreservationEffectiveness."Initial Effectiveness Pct" := 100;
        PreservationEffectiveness."Current Effectiveness Pct" := 100;
        PreservationEffectiveness."Preservation Status" := "Preservation Status"::Full;
        PreservationEffectiveness."Last Calculated Date" := Today();
        PreservationEffectiveness."Climate Zone Code" := ClimateZoneCode;
        PreservationEffectiveness."Is Climate Compatible" := IsCompatible;
        PreservationEffectiveness."Degradation Rate Applied" := DegradationRate;
        PreservationEffectiveness.Quantity := Qty;
        PreservationEffectiveness.Insert(true);
    end;

    local procedure GetLocationClimateZone(LocationCode: Code[10]): Code[20]
    var
        Location: Record Location;
    begin
        if Location.Get(LocationCode) then;
        // Climate zone field added via table extension
        exit('');
    end;
}
