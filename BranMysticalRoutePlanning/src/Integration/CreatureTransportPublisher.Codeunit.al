namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Fires an integration event when a shipment with living-cargo type is booked.
/// WeltinaMultiHabitatManagement subscribes to this event to create CreatureTransportRequest
/// records, alerting warden staff to prepare habitat and care protocols before the creature arrives.
/// </summary>
codeunit 50024 CreatureTransportPublisher
{
    /// <summary>
    /// Call this from the shipment booking workflow whenever a shipment line or header
    /// is flagged as living-cargo. Raises OnLivingCargoShipmentBooked so that Weltina's
    /// extension can react without a direct dependency on this extension.
    /// </summary>
    procedure NotifyLivingCargoBooked(
        ShipmentNo: Code[20];
        SpeciesCode: Code[20];
        Quantity: Decimal;
        OriginLocationCode: Code[10];
        DestinationLocationCode: Code[10];
        ExpectedArrival: Date)
    var
        IntEvents: Codeunit CreatureTransportIntegrationEvents;
    begin
        IntEvents.OnLivingCargoShipmentBooked(
            ShipmentNo,
            SpeciesCode,
            Quantity,
            OriginLocationCode,
            DestinationLocationCode,
            ExpectedArrival);
    end;
}
