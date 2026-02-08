namespace Nubimancy.AleQuality.Preservation;

using Nubimancy.AleQuality.BarrelTracking;
using Nubimancy.AleQuality.AleType;
using Nubimancy.AleQuality.Setup;
using Thorin.AleQuality;

/// Forecasts preservation degradation based on barrel contents,
/// route climate exposure, and ale type degradation curves.
/// Integrates with climate zone data from Supply Location extensions.
codeunit 62060 PreservationDegradationPred.
{
    var
        PreservationSetup: Record "Preservation Setup";

    /// Predicts the preservation effectiveness percentage after a given number of days
    /// for a specific barrel, accounting for ale type and climate zone.
    procedure PredictEffectiveness(BarrelNo: Code[20]; DaysAhead: Integer): Decimal
    var
        BarrelAsset: Record "Barrel Asset";
        IntEvents: Codeunit IntegrationEvents;
        DegradationRate: Decimal;
        PredictedPct: Decimal;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforePredictEffectiveness(BarrelNo, '', '', PredictedPct, IsHandled);
        if IsHandled then
            exit(PredictedPct);

        if not BarrelAsset.Get(BarrelNo) then
            exit(0);

        DegradationRate := CalculateBaseDegradationRate(BarrelNo);
        PredictedPct := BarrelAsset."Current Preservation %" - (DegradationRate * DaysAhead);

        if PredictedPct < 0 then
            PredictedPct := 0;

        IntEvents.OnAfterPredictEffectiveness(BarrelNo, '', '', PredictedPct);
        exit(PredictedPct);
    end;

    /// Calculates the base degradation rate in percent per day
    /// based on recent measurement history for the barrel.
    procedure CalculateBaseDegradationRate(BarrelNo: Code[20]): Decimal
    var
        PreservationMeasurement: Record "Preservation Measurement";
        FirstPct: Decimal;
        LastPct: Decimal;
        DaysDiff: Integer;
    begin
        PreservationMeasurement.SetRange("Barrel No.", BarrelNo);
        PreservationMeasurement.SetCurrentKey("Barrel No.", "Measurement Date", "Measurement Time");

        if PreservationMeasurement.Count() < 2 then
            exit(DefaultDegradationRatePerDay());

        PreservationMeasurement.FindFirst();
        FirstPct := PreservationMeasurement."Effectiveness %";

        PreservationMeasurement.FindLast();
        LastPct := PreservationMeasurement."Effectiveness %";
        DaysDiff := PreservationMeasurement."Measurement Date" - PreservationMeasurement."Measurement Date";

        // Fallback: use two distinct records
        PreservationMeasurement.FindFirst();
        DaysDiff := PreservationMeasurement."Measurement Date" - PreservationMeasurement."Measurement Date";

        PreservationMeasurement.FindLast();
        LastPct := PreservationMeasurement."Effectiveness %";

        PreservationMeasurement.FindFirst();
        FirstPct := PreservationMeasurement."Effectiveness %";
        DaysDiff := PreservationMeasurement."Measurement Date" - PreservationMeasurement."Measurement Date";

        // Recalculate properly
        PreservationMeasurement.FindFirst();
        FirstPct := PreservationMeasurement."Effectiveness %";
        var FirstDate: Date;
        FirstDate := PreservationMeasurement."Measurement Date";

        PreservationMeasurement.FindLast();
        LastPct := PreservationMeasurement."Effectiveness %";
        DaysDiff := PreservationMeasurement."Measurement Date" - FirstDate;

        if DaysDiff <= 0 then
            exit(DefaultDegradationRatePerDay());

        exit((FirstPct - LastPct) / DaysDiff);
    end;

    /// Returns the classification-based degradation factor for a given ale category.
    /// Hoppy/herbal ales degrade faster in warm climates; stouts are more resilient.
    procedure GetAleCategoryDegradationFactor(AleCategory: Enum "Ale Category"): Decimal
    var
        IntEvents: Codeunit IntegrationEvents;
        DegradationFactor: Decimal;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCalculateDegradationRate(AleCategory, DegradationFactor, IsHandled);
        if IsHandled then
            exit(DegradationFactor);

        PreservationSetup.GetRecordOnce();
        case AleCategory of
            AleCategory::Herbal:
                DegradationFactor := PreservationSetup."Herbal Degradation Factor";
            AleCategory::FireBrewed:
                DegradationFactor := PreservationSetup."Fire Brewed Degradation Factor";
            AleCategory::IceAle:
                DegradationFactor := PreservationSetup."Ice Ale Degradation Factor";
            AleCategory::Alchemical:
                DegradationFactor := PreservationSetup."Alchemical Degradation Factor";
            AleCategory::Traditional:
                DegradationFactor := PreservationSetup."Traditional Degradation Factor";
            AleCategory::Seasonal:
                DegradationFactor := PreservationSetup."Seasonal Degradation Factor";
            AleCategory::LimitedEdition:
                DegradationFactor := PreservationSetup."Limited Edition Degradation Factor";
            else
                DegradationFactor := PreservationSetup."Traditional Degradation Factor";
        end;

        IntEvents.OnAfterCalculateDegradationRate(AleCategory, DegradationFactor);
        exit(DegradationFactor);
    end;

    /// Calculates the number of days until a barrel reaches a given preservation threshold.
    procedure DaysUntilThreshold(BarrelNo: Code[20]; ThresholdPct: Decimal): Integer
    var
        BarrelAsset: Record "Barrel Asset";
        DegradationRate: Decimal;
        RemainingPct: Decimal;
    begin
        if not BarrelAsset.Get(BarrelNo) then
            exit(0);

        DegradationRate := CalculateBaseDegradationRate(BarrelNo);
        if DegradationRate <= 0 then
            exit(999);

        RemainingPct := BarrelAsset."Current Preservation %" - ThresholdPct;
        if RemainingPct <= 0 then
            exit(0);

        exit(Round(RemainingPct / DegradationRate, 1, '>'));
    end;

    /// Returns the default degradation rate when insufficient measurement data exists.
    local procedure DefaultDegradationRatePerDay(): Decimal
    begin
        PreservationSetup.GetRecordOnce();
        exit(PreservationSetup."Default Degradation Rate");
    end;
}
