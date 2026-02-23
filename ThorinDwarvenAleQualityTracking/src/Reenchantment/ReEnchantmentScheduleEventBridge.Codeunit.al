namespace Nubimancy.AleQuality.Reenchantment;

using Nubimancy.AleQuality.BarrelTracking;
using Thorin.AleQuality;

/// Bridges the BarrelReenchantmentScheduler's OnAfterScheduleReenchantment event
/// to the cross-extension ReEnchantmentOrderPublisher. This keeps the publisher
/// decoupled from the scheduler and follows the event-driven integration pattern.
codeunit 62066 ReEnchantScheduleEventBridge
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::IntegrationEvents, OnAfterScheduleReenchantment, '', false, false)]
    local procedure OnAfterScheduleReenchantment_PublishToDelyra(var BarrelAsset: Record BarrelAsset)
    var
        Publisher: Codeunit ReEnchantmentOrderPublisher;
    begin
        Publisher.PublishReEnchantmentScheduled(BarrelAsset);
    end;
}
