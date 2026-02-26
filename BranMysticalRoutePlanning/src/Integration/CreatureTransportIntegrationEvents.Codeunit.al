namespace Nubimancy.MysticalRoute.Integration;

/// <summary>
/// Retired local integration event codeunit for creature transport notifications.
/// The event has moved to CrossHeroRelayEvents (codeunit 80061) in NimbusCoreFoundation,
/// which is the shared relay point for cross-hero events between BranMysticalRoutePlanning
/// and WeltinaMultiHabitatManagement.
/// </summary>
codeunit 50025 CreatureTransportIntegrationEvents
{
    /// <summary>
    /// Obsolete. Use CrossHeroRelayEvents.OnCreatureTransportNotified instead.
    /// CreatureTransportPublisher now raises the relay event directly via CrossHeroRelayEvents
    /// in NimbusCoreFoundation. This procedure is retained only to avoid breaking any
    /// existing compiled objects that reference this codeunit; remove references before
    /// the next major version.
    /// </summary>
    [Obsolete('Event moved to CrossHeroRelayEvents.OnCreatureTransportNotified in NimbusCoreFoundation. Update all subscribers and callers to use Codeunit::CrossHeroRelayEvents.', '2.0')]
    procedure OnLivingCargoShipmentBooked(
        ShipmentNo: Code[20];
        SpeciesCode: Code[20];
        Quantity: Decimal;
        OriginLocationCode: Code[10];
        DestinationLocationCode: Code[10];
        ExpectedArrival: Date)
    begin
    end;
}
