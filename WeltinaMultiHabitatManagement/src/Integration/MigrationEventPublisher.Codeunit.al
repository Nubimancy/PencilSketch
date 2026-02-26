namespace Nubimancy.MultiHabitat.Integration;

using Nubimancy.MultiHabitat.Warden;
using Nubimancy.CoreFoundation.Integration;

/// <summary>
/// Publishes integration events when creature migration patterns are updated
/// or new migration corridors are recorded. Calls CrossHeroRelayEvents so that
/// any subscriber across all hero extensions (e.g., BranMysticalRoutePlanning)
/// can react to corridor hazard data without a direct dependency on this extension.
/// </summary>
codeunit 58004 MigrationEventPublisher
{
    /// <summary>
    /// Call this procedure whenever a migration corridor is created or its pattern is updated.
    /// It calls CrossHeroRelayEvents.OnCreatureMigrationHazardAlerted so that dependent
    /// extensions can react without a direct dependency on this extension.
    /// </summary>
    procedure PublishMigrationUpdated(SpeciesCode: Code[20]; CorridorFrom: Code[20]; CorridorTo: Code[20]; Severity: Integer; MigrationDate: Date; Notes: Text[250])
    var
        RelayEvents: Codeunit CrossHeroRelayEvents;
    begin
        RelayEvents.OnCreatureMigrationHazardAlerted(SpeciesCode, CorridorFrom, CorridorTo, Severity, MigrationDate, Notes);
    end;
}
