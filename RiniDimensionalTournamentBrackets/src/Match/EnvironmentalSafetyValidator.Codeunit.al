namespace Nubimancy.Tournament.Match;

using Nubimancy.Tournament.Arena;
using Rini.Tournament.Integration;

codeunit 53021 EnvironmentalSafetyValidator
{
    Caption = 'Environmental Safety Validator';

    var
        // Severity thresholds as constants (not magic numbers)
        NormalMaxPct: Label '20', Locked = true;
        ElevatedMaxPct: Label '40', Locked = true;
        HazardousMaxPct: Label '60', Locked = true;
        DangerousMaxPct: Label '80', Locked = true;
        SafetyExceededErr: Label '%1 Arena conditions exceed safety threshold (%2% > %3% %4 limit)', Comment = '%1=Arena name, %2=Current %, %3=Threshold %, %4=Severity level';
        SafetyHoldMsg: Label 'Delay match or relocate to alternate arena?';

    procedure ValidateConditionsForMatch(ArenaProfileCode: Code[20]; EventNo: Code[20]): Boolean
    var
        ArenaProfile: Record "Arena Profile";
        ConditionLog: Record "Environmental Condition Log";
        IntEvents: Codeunit IntegrationEvents;
        CurrentRisk: Decimal;
        ErrorInfo: ErrorInfo;
        IsHandled: Boolean;
        MatchDate: Date;
    begin
        MatchDate := Today;
        IntEvents.OnBeforeValidateEnvironmentalConditions(ArenaProfileCode, MatchDate, IsHandled);
        if IsHandled then
            exit(true);

        if not ArenaProfile.Get(ArenaProfileCode) then
            exit(true);

        CurrentRisk := GetCurrentRiskPercentage(ArenaProfileCode);

        if CurrentRisk > ArenaProfile."Safety Threshold %" then begin
            LogCondition(ArenaProfileCode, EventNo, CurrentRisk, true);
            ErrorInfo.Title := 'Safety Threshold Exceeded';
            ErrorInfo.Message := StrSubstNo(SafetyExceededErr,
                ArenaProfile.Name,
                CurrentRisk,
                ArenaProfile."Safety Threshold %",
                GetSeverityName(CurrentRisk));
            ErrorInfo.AddAction('View Arena Details', Codeunit::"Environmental Safety Validator", 'ViewArenaDetails');
            ErrorInfo.AddAction('Change Status', Codeunit::"Environmental Safety Validator", 'ChangeArenaStatus');
            Error(ErrorInfo);
        end;

        LogCondition(ArenaProfileCode, EventNo, CurrentRisk, false);
        IntEvents.OnAfterValidateEnvironmentalConditions(ArenaProfileCode, MatchDate, true);
        exit(true);
    end;

    procedure GetSeverityFromPercentage(RiskPct: Decimal): Enum "Environmental Severity"
    begin
        case true of
            RiskPct > 80:
                exit("Environmental Severity"::Extreme);
            RiskPct > 60:
                exit("Environmental Severity"::Dangerous);
            RiskPct > 40:
                exit("Environmental Severity"::Hazardous);
            RiskPct > 20:
                exit("Environmental Severity"::Elevated);
            else
                exit("Environmental Severity"::Normal);
        end;
    end;

    local procedure GetSeverityName(RiskPct: Decimal): Text
    begin
        case true of
            RiskPct > 80:
                exit('Extreme');
            RiskPct > 60:
                exit('Dangerous');
            RiskPct > 40:
                exit('Hazardous');
            RiskPct > 20:
                exit('Elevated');
            else
                exit('Normal');
        end;
    end;

    local procedure GetCurrentRiskPercentage(ArenaProfileCode: Code[20]): Decimal
    var
        ArenaProfile: Record "Arena Profile";
    begin
        // Returns current environmental risk percentage
        // In a full implementation, this would integrate with real-time monitoring
        if ArenaProfile.Get(ArenaProfileCode) then
            exit(ArenaProfile."Environmental Risk %");
        exit(0);
    end;

    local procedure LogCondition(ArenaProfileCode: Code[20]; EventNo: Code[20]; RiskPct: Decimal; SafetyHold: Boolean)
    var
        ConditionLog: Record "Environmental Condition Log";
    begin
        ConditionLog.Init();
        ConditionLog."Arena Profile Code" := ArenaProfileCode;
        ConditionLog."Event No." := EventNo;
        ConditionLog."Log DateTime" := CurrentDateTime;
        ConditionLog.Severity := GetSeverityFromPercentage(RiskPct);
        ConditionLog."Risk Percentage" := RiskPct;
        ConditionLog."Safety Hold Active" := SafetyHold;
        ConditionLog.Insert(true);
    end;

    procedure ClearSafetyHold(EntryNo: Integer; ClearedBy: Text[100])
    var
        ConditionLog: Record "Environmental Condition Log";
    begin
        ConditionLog.Get(EntryNo);
        ConditionLog."Safety Hold Active" := false;
        ConditionLog."Safety Hold Cleared By" := ClearedBy;
        ConditionLog."Safety Hold Cleared DateTime" := CurrentDateTime;
        ConditionLog.Modify(true);
    end;
}
