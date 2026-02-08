namespace Nubimancy.AleQuality.Preservation;

using Nubimancy.AleQuality.BarrelTracking;

/// Checks preservation and quality measurements against defined thresholds
/// and triggers alerts when barrels approach minimum acceptable levels.
/// Threshold constants: Full >= 95%, Good >= 80%, Adequate >= 65%, Low >= 50%, Critical < 50%.
codeunit 62061 "Quality Threshold Monitor"
{
    /// Evaluates all active barrels and returns a count of barrels below the alert threshold.
    procedure EvaluateFleetPreservation(): Integer
    var
        BarrelAsset: Record "Barrel Asset";
        AlertCount: Integer;
    begin
        BarrelAsset.SetFilter("Barrel Status", '%1|%2|%3',
            BarrelAsset."Barrel Status"::InService,
            BarrelAsset."Barrel Status"::InTransit,
            BarrelAsset."Barrel Status"::AtTavern);
        BarrelAsset.SetLoadFields("Current Preservation %");
        if BarrelAsset.FindSet() then
            repeat
                if IsPreservationBelowAlertThreshold(BarrelAsset) then
                    AlertCount += 1;
            until BarrelAsset.Next() = 0;
        exit(AlertCount);
    end;

    /// Checks whether a single barrel is below the alert threshold.
    procedure IsPreservationBelowAlertThreshold(BarrelAsset: Record "Barrel Asset"): Boolean
    begin
        exit(BarrelAsset."Current Preservation %" < AlertThresholdPct());
    end;

    /// Determines the Preservation Level enum value from a percentage.
    procedure GetPreservationLevel(EffectivenessPct: Decimal): Enum "Preservation Level"
    begin
        if EffectivenessPct >= FullThresholdPct() then
            exit("Preservation Level"::Full);
        if EffectivenessPct >= GoodThresholdPct() then
            exit("Preservation Level"::Good);
        if EffectivenessPct >= AdequateThresholdPct() then
            exit("Preservation Level"::Adequate);
        if EffectivenessPct >= LowThresholdPct() then
            exit("Preservation Level"::Low);
        if EffectivenessPct > 0 then
            exit("Preservation Level"::Critical);
        exit("Preservation Level"::Failed);
    end;

    /// Updates the preservation level on a barrel asset record based on its current percentage.
    procedure UpdateBarrelPreservationLevel(var BarrelAsset: Record "Barrel Asset")
    begin
        BarrelAsset."Current Preservation Level" := GetPreservationLevel(BarrelAsset."Current Preservation %");
        BarrelAsset.Modify(true);
    end;

    // Threshold constants
    procedure FullThresholdPct(): Decimal
    begin
        exit(95);
    end;

    procedure GoodThresholdPct(): Decimal
    begin
        exit(80);
    end;

    procedure AdequateThresholdPct(): Decimal
    begin
        exit(65);
    end;

    procedure LowThresholdPct(): Decimal
    begin
        exit(50);
    end;

    /// The alert threshold is the Adequate boundary: below 65% triggers concern.
    procedure AlertThresholdPct(): Decimal
    begin
        exit(65);
    end;
}
