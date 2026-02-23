namespace Nubimancy.MysticalRoute.Contested;

/// <summary>
/// Classifies the contested nature of a route.
/// Used on DualKingdomPermit and route segment records to govern permit issuance
/// and diplomatic access eligibility checks.
/// </summary>
enum 50013 ContestedRouteType
{
    Extensible = true;

    value(0; Standard)
    {
        Caption = 'Standard';
    }
    value(1; Contested)
    {
        Caption = 'Contested';
    }
    value(2; DisputedBorder)
    {
        Caption = 'Disputed Border';
    }
    value(3; ActiveConflict)
    {
        Caption = 'Active Conflict';
    }
    value(4; CeasefireZone)
    {
        Caption = 'Ceasefire Zone';
    }
    value(5; NeutralCorridor)
    {
        Caption = 'Neutral Corridor';
    }
}
