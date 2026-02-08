namespace Nubimancy.Tournament.Fighter;

/// <summary>
/// Defines the primary combat styles used by fighters in tournament competition.
/// Used in fighter registration, bracket management, and style-specific rule matching.
/// </summary>
enum 53001 CombatStyle
{
    Extensible = true;
    Caption = 'Combat Style';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Striker)
    {
        Caption = 'Striker';
    }
    value(2; Grappler)
    {
        Caption = 'Grappler';
    }
    value(3; Defensive)
    {
        Caption = 'Defensive';
    }
    value(4; Balanced)
    {
        Caption = 'Balanced';
    }
    value(5; Tactical)
    {
        Caption = 'Tactical';
    }
}
