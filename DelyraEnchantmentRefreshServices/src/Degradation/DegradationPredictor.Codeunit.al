namespace Nubimancy.EnchantRefresh.Degradation;

using Nubimancy.EnchantRefresh.CoreModel;
using Delyra.EnchantmentRefresh;

codeunit 60020 DegradationPredictor
{
    /// Calculates the current effectiveness percentage based on enchantment type and days since enchantment.
    /// Uses the decay rate formula defined on the enchantment type.
    procedure CalculateEffectiveness(EnchantTypeCode: Code[20]; DaysSinceEnchantment: Integer): Decimal
    var
        EnchantType: Record "Enchantment Type";
        IntEvents: Codeunit IntegrationEvents;
        Effectiveness: Decimal;
        DegradationRatePctPerDay: Decimal;
        IsHandled: Boolean;
    begin
        if not EnchantType.Get(EnchantTypeCode) then
            exit(0);

        if EnchantType."Expected Lifespan (Days)" = 0 then
            exit(100);

        // Allow custom degradation prediction via events
        DegradationRatePctPerDay := 0;
        IntEvents.OnBeforePredictDegradationRate('', EnchantTypeCode, 100, DegradationRatePctPerDay, IsHandled);
        if IsHandled and (DegradationRatePctPerDay > 0) then begin
            Effectiveness := 100 - (DaysSinceEnchantment * DegradationRatePctPerDay);
        end else begin
            case UpperCase(EnchantType."Decay Rate Formula") of
                'LINEAR':
                    Effectiveness := CalculateLinearDecay(DaysSinceEnchantment, EnchantType."Expected Lifespan (Days)");
                'EXPONENTIAL':
                    Effectiveness := CalculateExponentialDecay(DaysSinceEnchantment, EnchantType."Decay Rate Pct");
                'STEPPED':
                    Effectiveness := CalculateSteppedDecay(DaysSinceEnchantment, EnchantType."Expected Lifespan (Days)");
                else
                    Effectiveness := CalculateLinearDecay(DaysSinceEnchantment, EnchantType."Expected Lifespan (Days)");
            end;
        end;

        if Effectiveness < 0 then
            Effectiveness := 0;
        if Effectiveness > 100 then
            Effectiveness := 100;

        Effectiveness := Round(Effectiveness, 0.01);

        if IsHandled then
            IntEvents.OnAfterPredictDegradationRate('', EnchantTypeCode, 100, DegradationRatePctPerDay);

        exit(Effectiveness);
    end;

    /// Predicts the number of days remaining before the enchantment reaches the critical threshold.
    procedure PredictDaysToThreshold(EnchantTypeCode: Code[20]; CurrentEffectivenessPct: Decimal; ThresholdPct: Decimal): Integer
    var
        EnchantType: Record "Enchantment Type";
        DailyDecay: Decimal;
    begin
        if not EnchantType.Get(EnchantTypeCode) then
            exit(0);

        if CurrentEffectivenessPct <= ThresholdPct then
            exit(0);

        if EnchantType."Expected Lifespan (Days)" = 0 then
            exit(999);

        // Use linear approximation for days remaining
        DailyDecay := 100 / EnchantType."Expected Lifespan (Days)";
        if DailyDecay = 0 then
            exit(999);

        exit(Round((CurrentEffectivenessPct - ThresholdPct) / DailyDecay, 1));
    end;

    /// Predicts the optimal refresh date based on enchantment type thresholds.
    /// Schedules refresh before the enchantment reaches critical level.
    procedure PredictOptimalRefreshDate(EnchantTypeCode: Code[20]; EnchantmentDate: Date; CurrentEffectivenessPct: Decimal): Date
    var
        EnchantType: Record "Enchantment Type";
        DaysToLow: Integer;
        SafetyMarginDays: Integer;
    begin
        if not EnchantType.Get(EnchantTypeCode) then
            exit(0D);

        // Schedule refresh before reaching Low threshold (buffer before Critical)
        DaysToLow := PredictDaysToThreshold(EnchantTypeCode, CurrentEffectivenessPct, EnchantType."Low Threshold Pct");

        // Apply safety margin of 15 days or 10% of remaining days
        SafetyMarginDays := Round(DaysToLow * 0.1, 1);
        if SafetyMarginDays < 15 then
            SafetyMarginDays := 15;
        if SafetyMarginDays > DaysToLow then
            SafetyMarginDays := DaysToLow;

        exit(Today() + DaysToLow - SafetyMarginDays);
    end;

    /// Creates a degradation measurement record for the specified service item.
    procedure CreateMeasurement(ServiceItemNo: Code[20]; ItemNo: Code[20]; EnchantTypeCode: Code[20]; EffectivenessPct: Decimal; DaysSinceEnchantment: Integer)
    var
        Measurement: Record "Degradation Measurement";
        EnchantType: Record "Enchantment Type";
    begin
        Measurement.Init();
        Measurement."Service Item No." := ServiceItemNo;
        Measurement."Item No." := ItemNo;
        Measurement."Enchantment Type Code" := EnchantTypeCode;
        Measurement."Measurement Date" := Today();
        Measurement."Effectiveness Pct" := EffectivenessPct;
        Measurement."Days Since Enchantment" := DaysSinceEnchantment;
        Measurement."Measured By" := CopyStr(UserId(), 1, 50);

        if EnchantType.Get(EnchantTypeCode) then begin
            Measurement."Degradation Level" := EnchantType.GetDegradationLevel(EffectivenessPct);
            Measurement."Predicted Days Remaining" := PredictDaysToThreshold(
                EnchantTypeCode, EffectivenessPct, EnchantType."Critical Threshold Pct");

            // Recommend method based on current degradation
            case Measurement."Degradation Level" of
                "Degradation Level"::Full,
                "Degradation Level"::Moderate:
                    Measurement."Recommended Method" := EnchantType."Default Refresh Method";
                "Degradation Level"::Low:
                    Measurement."Recommended Method" := "Refresh Method"::EnhancedRefresh;
                "Degradation Level"::Critical,
                "Degradation Level"::Failed:
                    Measurement."Recommended Method" := EnchantType."Critical Refresh Method";
            end;
        end;

        Measurement.Insert(true);
    end;

    /// Checks if a service item is degrading faster than expected and returns a warning message.
    procedure CheckFasterThanExpectedDegradation(ServiceItemNo: Code[20]; EnchantTypeCode: Code[20]; ActualEffectivenessPct: Decimal; DaysSinceEnchantment: Integer): Text[250]
    var
        ExpectedEffectiveness: Decimal;
        Variance: Decimal;
    begin
        ExpectedEffectiveness := CalculateEffectiveness(EnchantTypeCode, DaysSinceEnchantment);
        Variance := ExpectedEffectiveness - ActualEffectivenessPct;

        if Variance > 10 then
            exit(StrSubstNo('Service Item %1 degrading faster than expected. Expected %2%%, actual %3%%. Recommend early refresh.',
                ServiceItemNo, ExpectedEffectiveness, ActualEffectivenessPct));

        exit('');
    end;

    local procedure CalculateLinearDecay(DaysSinceEnchantment: Integer; ExpectedLifespanDays: Integer): Decimal
    begin
        // Linear: starts at 100%, reaches 0% at expected lifespan
        exit(100 - (DaysSinceEnchantment / ExpectedLifespanDays * 100));
    end;

    local procedure CalculateExponentialDecay(DaysSinceEnchantment: Integer; DailyDecayRatePct: Decimal): Decimal
    var
        Result: Decimal;
        i: Integer;
    begin
        // Exponential decay: each day reduces by DailyDecayRatePct of remaining
        Result := 100;
        for i := 1 to DaysSinceEnchantment do
            Result := Result * (1 - DailyDecayRatePct / 100);
        exit(Result);
    end;

    local procedure CalculateSteppedDecay(DaysSinceEnchantment: Integer; ExpectedLifespanDays: Integer): Decimal
    var
        PhaseLength: Integer;
    begin
        // Stepped: holds at 95% for first quarter, drops to 70% by half, 40% by three-quarters, then rapid decline
        if ExpectedLifespanDays = 0 then
            exit(0);

        PhaseLength := Round(ExpectedLifespanDays / 4, 1);

        if DaysSinceEnchantment <= PhaseLength then
            exit(95);
        if DaysSinceEnchantment <= PhaseLength * 2 then
            exit(70);
        if DaysSinceEnchantment <= PhaseLength * 3 then
            exit(40);
        exit(15);
    end;
}
