namespace Nubimancy.MultiHabitat.Integration;

using Nubimancy.MultiHabitat.Warden;

/// <summary>
/// Publishes integration events when creature migration patterns are updated
/// or new migration corridors are recorded. Subscriber extensions (e.g., BranMysticalRoutePlanning)
/// can subscribe to OnCreatureMigrationUpdated to receive corridor data as hazard flags.
/// </summary>
codeunit 58004 MigrationEventPublisher
{
    /// <summary>
    /// Call this procedure whenever a migration corridor is created or its pattern is updated.
    /// It fires the OnCreatureMigrationUpdated integration event so that dependent extensions
    /// (e.g., Bran's route planning) can react without a direct dependency on this extension.
    /// </summary>
    procedure PublishMigrationUpdated(SpeciesCode: Code[20]; CorridorFrom: Code[20]; CorridorTo: Code[20]; Severity: Integer; MigrationDate: Date; Notes: Text[250])
    begin
        OnCreatureMigrationUpdated(SpeciesCode, CorridorFrom, CorridorTo, Severity, MigrationDate, Notes);
    end;

    /// <summary>
    /// Integration event raised when a creature migration pattern is updated or a new migration
    /// corridor is recorded. BranMysticalRoutePlanning subscribes to this event via
    /// MigrationAlertSubscriber to automatically create CreatureMigrationAlert records linked
    /// to affected route segments.
    ///
    /// Parameters:
    ///   SpeciesCode     - The species undergoing migration.
    ///   CorridorFrom    - Origin location code of the migration corridor.
    ///   CorridorTo      - Destination location code of the migration corridor.
    ///   Severity        - Hazard severity on a 1-5 scale (1 = minor, 5 = critical).
    ///   MigrationDate   - The date on which the migration event was observed or updated.
    ///   Notes           - Free-text context for route planners.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnCreatureMigrationUpdated(SpeciesCode: Code[20]; CorridorFrom: Code[20]; CorridorTo: Code[20]; Severity: Integer; MigrationDate: Date; Notes: Text[250])
    begin
    end;
}
