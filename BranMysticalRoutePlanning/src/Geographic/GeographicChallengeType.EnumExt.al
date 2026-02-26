namespace Nubimancy.MysticalRoute.Geographic;

using Nubimancy.CoreFoundation.Geographic;

/// <summary>
/// Extends GeographicChallengeType with route challenge categories specific to
/// BranMysticalRoutePlanning: living-cargo shipments, active migration corridors,
/// and unstable portal zones.
/// </summary>
enumextension 50005 BranGeographicChallenges extends GeographicChallengeType
{
    value(50005; LivingCargoHazard)
    {
        Caption = 'Living Cargo Hazard';
    }
    value(50006; MigrationCorridor)
    {
        Caption = 'Active Migration Corridor';
    }
    value(50007; PortalInstability)
    {
        Caption = 'Portal Instability Zone';
    }
}
