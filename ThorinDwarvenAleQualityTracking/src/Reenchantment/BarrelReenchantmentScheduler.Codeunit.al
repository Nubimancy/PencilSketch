namespace Nubimancy.AleQuality.Reenchantment;

using Nubimancy.AleQuality.BarrelTracking;
using Nubimancy.AleQuality.Preservation;
using Nubimancy.AleQuality.Setup;
using Thorin.AleQuality;

/// Optimizes re-enchantment timing for enchanted barrels and coordinates
/// with Delyra's Enchantment Refresh Services for barrel maintenance.
/// Considers barrel age, usage patterns, degradation rate, and cost-effectiveness.
codeunit 62063 BarrelReenchant.Scheduler
{
    /// Evaluates all active barrels and schedules re-enchantment for those approaching the critical threshold.
    procedure EvaluateFleetReenchantmentNeeds(): Integer
    var
        BarrelAsset: Record "Barrel Asset";
        DegradationPredictor: Codeunit "Preservation Degradation Pred.";
        ScheduledCount: Integer;
        DaysUntilCritical: Integer;
    begin
        BarrelAsset.SetFilter("Barrel Status", '%1|%2|%3',
            BarrelAsset."Barrel Status"::InService,
            BarrelAsset."Barrel Status"::InTransit,
            BarrelAsset."Barrel Status"::AtTavern);
        BarrelAsset.SetLoadFields("No.");
        if BarrelAsset.FindSet() then
            repeat
                DaysUntilCritical := DegradationPredictor.DaysUntilThreshold(BarrelAsset."No.", CriticalThresholdPct());
                if DaysUntilCritical <= ReenchantmentLeadTimeDays() then begin
                    ScheduleReenchantment(BarrelAsset, DaysUntilCritical);
                    ScheduledCount += 1;
                end;
            until BarrelAsset.Next() = 0;
        exit(ScheduledCount);
    end;

    /// Schedules re-enchantment for a single barrel.
    procedure ScheduleReenchantment(var BarrelAsset: Record "Barrel Asset"; DaysUntilCritical: Integer)
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeScheduleReenchantment(BarrelAsset, IsHandled);
        if IsHandled then
            exit;

        if BarrelAsset."Next Re-enchantment Date" <> 0D then
            exit; // Already scheduled

        // Schedule before reaching critical, with buffer
        BarrelAsset."Next Re-enchantment Date" := CalcDate(StrSubstNo('<%1D>', DaysUntilCritical - ReenchantmentBufferDays()), Today());
        if BarrelAsset."Next Re-enchantment Date" < Today() then
            BarrelAsset."Next Re-enchantment Date" := Today();
        BarrelAsset.Modify(true);

        IntEvents.OnAfterScheduleReenchantment(BarrelAsset);
    end;

    /// Determines if a barrel should be retired rather than re-enchanted,
    /// based on cost-effectiveness: age, re-enchantment count, and usage history.
    procedure ShouldRetireBarrel(BarrelAsset: Record "Barrel Asset"): Boolean
    var
        IntEvents: Codeunit IntegrationEvents;
        ShouldRetire: Boolean;
        IsHandled: Boolean;
        TempBarrelAsset: Record "Barrel Asset";
    begin
        TempBarrelAsset := BarrelAsset;
        IntEvents.OnBeforeEvaluateRetirement(TempBarrelAsset, ShouldRetire, IsHandled);
        if IsHandled then
            exit(ShouldRetire);

        // Retire if re-enchanted too many times (diminishing returns)
        if BarrelAsset."Re-enchantment Count" >= MaxReenchantmentCount() then
            ShouldRetire := true
        // Retire if commissioned too long ago
        else if (BarrelAsset."Commissioned Date" <> 0D) and
           (Today() - BarrelAsset."Commissioned Date" > MaxBarrelAgeDays()) then
            ShouldRetire := true
        else
            ShouldRetire := false;

        TempBarrelAsset := BarrelAsset;
        IntEvents.OnAfterEvaluateRetirement(TempBarrelAsset, ShouldRetire);
        exit(ShouldRetire);
    end;

    /// Records the completion of a re-enchantment for a barrel.
    procedure CompleteReenchantment(var BarrelAsset: Record "Barrel Asset"; EnchantmentType: Text[50]; EffectivenessPct: Decimal; Cost: Decimal; VendorNo: Code[20])
    var
        BarrelEnchantmentRecord: Record "Barrel Enchantment Record";
        QualityThresholdMonitor: Codeunit "Quality Threshold Monitor";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCompleteReenchantment(BarrelAsset, Today(), IsHandled);
        if IsHandled then
            exit;

        // Create enchantment record
        BarrelEnchantmentRecord.Init();
        BarrelEnchantmentRecord."Barrel No." := BarrelAsset."No.";
        BarrelEnchantmentRecord."Enchantment Date" := Today();
        BarrelEnchantmentRecord."Enchantment Type" := EnchantmentType;
        BarrelEnchantmentRecord."Expected Lifespan (Days)" := BarrelAsset."Expected Lifespan (Days)";
        BarrelEnchantmentRecord."Initial Effectiveness %" := EffectivenessPct;
        BarrelEnchantmentRecord.Cost := Cost;
        BarrelEnchantmentRecord."Vendor No." := VendorNo;
        BarrelEnchantmentRecord.Insert(true);

        // Update barrel
        BarrelAsset."Enchantment Date" := Today();
        BarrelAsset."Enchantment Type" := EnchantmentType;
        BarrelAsset."Re-enchantment Count" += 1;
        BarrelAsset."Current Preservation %" := EffectivenessPct;
        BarrelAsset."Current Preservation Level" := QualityThresholdMonitor.GetPreservationLevel(EffectivenessPct);
        BarrelAsset."Last Measurement Date" := Today();
        BarrelAsset."Next Re-enchantment Date" := 0D;
        BarrelAsset."Barrel Status" := BarrelAsset."Barrel Status"::InService;
        BarrelAsset.Modify(true);

        IntEvents.OnAfterCompleteReenchantment(BarrelAsset);
    end;

    /// Returns barrels that are due for re-enchantment within the specified number of days.
    procedure GetBarrelsDueForReenchantment(WithinDays: Integer; var TempBarrelAsset: Record "Barrel Asset" temporary)
    var
        BarrelAsset: Record "Barrel Asset";
    begin
        TempBarrelAsset.Reset();
        TempBarrelAsset.DeleteAll();

        BarrelAsset.SetFilter("Next Re-enchantment Date", '%1..%2', Today(), CalcDate(StrSubstNo('<%1D>', WithinDays), Today()));
        BarrelAsset.SetFilter("Barrel Status", '<>%1', BarrelAsset."Barrel Status"::Retired);
        if BarrelAsset.FindSet() then
            repeat
                TempBarrelAsset.TransferFields(BarrelAsset);
                TempBarrelAsset.Insert();
            until BarrelAsset.Next() = 0;
    end;

    // Configuration helpers

    /// The preservation percentage at which a barrel is considered critical.
    local procedure CriticalThresholdPct(): Decimal
    var
        PreservationSetup: Record "Preservation Setup";
    begin
        PreservationSetup.GetRecordOnce();
        exit(PreservationSetup."Critical Threshold %");
    end;

    /// Number of days lead time needed to arrange re-enchantment with Delyra.
    local procedure ReenchantmentLeadTimeDays(): Integer
    var
        PreservationSetup: Record "Preservation Setup";
    begin
        PreservationSetup.GetRecordOnce();
        exit(PreservationSetup."Reenchantment Lead Time Days");
    end;

    /// Buffer days before critical threshold to schedule re-enchantment.
    local procedure ReenchantmentBufferDays(): Integer
    var
        PreservationSetup: Record "Preservation Setup";
    begin
        PreservationSetup.GetRecordOnce();
        exit(PreservationSetup."Reenchantment Buffer Days");
    end;

    /// Maximum number of re-enchantments before retirement is recommended.
    local procedure MaxReenchantmentCount(): Integer
    var
        PreservationSetup: Record "Preservation Setup";
    begin
        PreservationSetup.GetRecordOnce();
        exit(PreservationSetup."Max Reenchantment Count");
    end;

    /// Maximum barrel age in days before retirement is recommended.
    local procedure MaxBarrelAgeDays(): Integer
    var
        PreservationSetup: Record "Preservation Setup";
    begin
        PreservationSetup.GetRecordOnce();
        exit(PreservationSetup."Max Barrel Age Days");
    end;
}
