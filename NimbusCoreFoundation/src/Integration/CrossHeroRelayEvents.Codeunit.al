namespace Nubimancy.CoreFoundation.Integration;

/// <summary>
/// Relay codeunit for cross-hero integration events that cannot use peer-to-peer
/// app.json dependencies. Both Bran (NimbusSupply) and Weltina (NimbusExhibition)
/// depend on NimbusCoreFoundation, making this the legal shared relay point.
/// BranMysticalRoutePlanning calls OnCreatureTransportNotified; WeltinaMultiHabitatManagement subscribes.
/// WeltinaMultiHabitatManagement calls OnCreatureMigrationHazardAlerted; BranMysticalRoutePlanning subscribes.
/// </summary>
codeunit 80061 CrossHeroRelayEvents
{
    /// <summary>
    /// Raised by BranMysticalRoutePlanning when a living cargo shipment transitions to InTransit.
    /// WeltinaMultiHabitatManagement subscribes to this event to create a CreatureTransportRequest
    /// so warden staff can prepare habitat and care protocols before creatures arrive.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnCreatureTransportNotified(
        ShipmentNo: Code[20];
        SpeciesCode: Code[20];
        Quantity: Decimal;
        OriginLocationCode: Code[10];
        DestinationLocationCode: Code[10];
        ExpectedArrival: Date)
    begin
    end;

    /// <summary>
    /// Raised by WeltinaMultiHabitatManagement when a MigrationCorridor record is inserted or modified.
    /// BranMysticalRoutePlanning subscribes to this event to create a CreatureMigrationAlert
    /// so route planners automatically see active migration corridors as hazard flags on their routes.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnCreatureMigrationHazardAlerted(
        SpeciesCode: Code[20];
        CorridorFrom: Code[20];
        CorridorTo: Code[20];
        Severity: Integer;
        MigrationDate: Date;
        Notes: Text[250])
    begin
    end;
}
