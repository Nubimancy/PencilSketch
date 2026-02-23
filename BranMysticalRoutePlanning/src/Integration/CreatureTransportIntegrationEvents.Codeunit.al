namespace Nubimancy.MysticalRoute.Integration;

/// <summary>
/// Integration event contract for creature transport notifications.
/// Defined in BranMysticalRoutePlanning so that subscriber extensions such as
/// WeltinaMultiHabitatManagement can bind without coupling back to publisher internals.
/// </summary>
codeunit 50025 CreatureTransportIntegrationEvents
{
    /// <summary>
    /// Raised when a shipment carrying living cargo is booked.
    /// Subscribers should create care preparation records for the arriving creatures.
    /// </summary>
    /// <param name="ShipmentNo">The source shipment number from BranMysticalRoutePlanning.</param>
    /// <param name="SpeciesCode">The species code of the creature(s) being transported.</param>
    /// <param name="Quantity">Number of creatures on this shipment.</param>
    /// <param name="OriginLocationCode">Departure location code.</param>
    /// <param name="DestinationLocationCode">Destination location code.</param>
    /// <param name="ExpectedArrival">Expected date of arrival at the destination.</param>
    [IntegrationEvent(false, false)]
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
