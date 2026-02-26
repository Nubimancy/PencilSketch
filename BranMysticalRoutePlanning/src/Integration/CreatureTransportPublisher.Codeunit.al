namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.CoreFoundation.Integration;
using Nubimancy.Supply.Logistics;

/// <summary>
/// Fires a cross-hero relay event when a shipment with living-cargo type is booked.
/// WeltinaMultiHabitatManagement subscribes to CrossHeroRelayEvents.OnCreatureTransportNotified
/// to create CreatureTransportRequest records, alerting warden staff to prepare habitat and
/// care protocols before the creature arrives.
/// </summary>
codeunit 50024 CreatureTransportPublisher
{
    /// <summary>
    /// Call this from the shipment booking workflow whenever a shipment line or header
    /// is flagged as living-cargo. Raises CrossHeroRelayEvents.OnCreatureTransportNotified
    /// so that Weltina's extension can react without a direct dependency on this extension.
    /// </summary>
    procedure NotifyLivingCargoBooked(
        ShipmentNo: Code[20];
        SpeciesCode: Code[20];
        Quantity: Decimal;
        OriginLocationCode: Code[10];
        DestinationLocationCode: Code[10];
        ExpectedArrival: Date)
    var
        RelayEvents: Codeunit CrossHeroRelayEvents;
    begin
        RelayEvents.OnCreatureTransportNotified(
            ShipmentNo,
            SpeciesCode,
            Quantity,
            OriginLocationCode,
            DestinationLocationCode,
            ExpectedArrival);
    end;
}
