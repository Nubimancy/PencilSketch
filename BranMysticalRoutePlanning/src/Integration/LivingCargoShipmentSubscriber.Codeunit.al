namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.Supply;

/// <summary>
/// Subscribes to NimbusSupply's OnAfterUpdateShipmentStatus integration event.
/// When a shipment transitions to InTransit (booking confirmed for dispatch), loops
/// its shipment lines for any flagged as LivingCargo and calls
/// CreatureTransportPublisher.NotifyLivingCargoBooked() for each one.
/// That call triggers Weltina's CreatureTransportSubscriber to create a
/// CreatureTransportRequest so warden staff can prepare habitat and care protocols
/// before the creatures arrive.
///
/// NimbusSupply IntegrationEvents codeunit is 81799; numeric ID used here to avoid
/// naming ambiguity with BranMysticalRoutePlanning's own IntegrationEvents (50799).
/// </summary>
codeunit 50041 LivingCargoShipmentSubscriber
{
    [EventSubscriber(ObjectType::Codeunit, 81799, 'OnAfterUpdateShipmentStatus', '', false, false)]
    local procedure HandleShipmentStatusUpdated(var ShipmentHeader: Record ShipmentHeader; OldStatus: Enum "Shipment Status")
    var
        ShipmentLine: Record ShipmentLine;
        Publisher: Codeunit CreatureTransportPublisher;
    begin
        // Only act on the transition TO InTransit (shipment confirmed for dispatch)
        if ShipmentHeader.ShipmentStatus <> ShipmentHeader.ShipmentStatus::InTransit then
            exit;
        if OldStatus = OldStatus::InTransit then
            exit;

        ShipmentLine.SetRange(ShipmentNo., ShipmentHeader."No.");
        ShipmentLine.SetRange(LivingCargo, true);
        if ShipmentLine.FindSet() then
            repeat
                Publisher.NotifyLivingCargoBooked(
                    ShipmentHeader."No.",
                    ShipmentLine.SpeciesCode,
                    ShipmentLine.Quantity,
                    ShipmentHeader.OriginLocationCode,
                    ShipmentHeader.DestinationLocationCode,
                    ShipmentHeader.ExpectedDeliveryDate);
            until ShipmentLine.Next() = 0;
    end;
}
