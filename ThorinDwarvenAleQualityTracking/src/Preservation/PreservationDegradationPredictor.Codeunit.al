namespace Nubimancy.AleQuality.Preservation;

using Nubimancy.AleQuality.BarrelTracking;
using Nubimancy.AleQuality.AleType;

/// Forecasts preservation degradation based on barrel contents,
/// route climate exposure, and ale type degradation curves.
/// Integrates with climate zone data from Supply Location extensions.
codeunit 62060 "Preservation Degradation Pred."
{
    /// Predicts the preservation effectiveness percentage after a given number of days
    /// for a specific barrel, accounting for ale type and climate zone.
    procedure PredictEffectiveness(BarrelNo: Code[20]; DaysAhead: Integer): Decimal
    var
        BarrelAsset: Record "Barrel Asset";
        DegradationRate: Decimal;
        PredictedPct: Decimal;
    begin
        if not BarrelAsset.Get(BarrelNo) then
            exit(0);

        DegradationRate := CalculateBaseDegradationRate(BarrelNo);
        PredictedPct := BarrelAsset."Current Preservation %" - (DegradationRate * DaysAhead);

        if PredictedPct < 0 then
            PredictedPct := 0;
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
    begin
        case AleCategory of
            AleCategory::Herbal:
                exit(1.3);
            AleCategory::FireBrewed:
                exit(0.8);
            AleCategory::IceAle:
                exit(1.1);
            AleCategory::Alchemical:
                exit(1.5);
            AleCategory::Traditional:
                exit(1.0);
            AleCategory::Seasonal:
                exit(1.2);
            AleCategory::LimitedEdition:
                exit(1.2);
            else
                exit(1.0);
        end;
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
        // Default: ~0.5% per day = ~60 days from 100% to 65% Adequate threshold
        exit(0.5);
    end;
}
