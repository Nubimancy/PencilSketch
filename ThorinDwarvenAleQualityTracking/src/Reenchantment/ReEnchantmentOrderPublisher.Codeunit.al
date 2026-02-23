namespace Nubimancy.AleQuality.Reenchantment;

using Nubimancy.AleQuality.BarrelTracking;
using Thorin.AleQuality;

/// Publishes barrel re-enchantment scheduling events to cross-extension subscribers.
/// When a barrel's re-enchantment is scheduled via BarrelReenchantmentScheduler,
/// this codeunit fires the OnBarrelReEnchantmentScheduled integration event so that
/// Delyra's EnchantmentRefreshServices can create a corresponding InboundServiceRequest.
codeunit 62065 ReEnchantmentOrderPublisher
{
    /// Fires the cross-extension integration event for a barrel that has been scheduled
    /// for re-enchantment. Called by BarrelReenchantmentScheduler after scheduling.
    procedure PublishReEnchantmentScheduled(BarrelAsset: Record BarrelAsset)
    var
        IntEvents: Codeunit IntegrationEvents;
    begin
        if BarrelAsset."No." = '' then
            exit;
        if BarrelAsset."Next Re-enchantment Date" = 0D then
            exit;

        IntEvents.OnBarrelReEnchantmentScheduled(
            BarrelAsset."No.",
            BarrelAsset.Description,
            BarrelAsset."Next Re-enchantment Date",
            BarrelAsset."Enchantment Type",
            UserId());
    end;
}
