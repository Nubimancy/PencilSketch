namespace Nubimancy.FighterProgression.FighterProfile;

/// <summary>
/// Defines the primary fighting styles for combat classification.
/// Used in fighter profiling and arena compatibility analysis.
/// </summary>
enum 54010 FightingStyle
{
    Extensible = true;
    Caption = 'Fighting Style';

    value(0; CloseCombat)
    {
        Caption = 'Close Combat';
    }
    value(1; LongRange)
    {
        Caption = 'Long Range';
    }
    value(2; Grappling)
    {
        Caption = 'Grappling';
    }
    value(3; MixedTechniques)
    {
        Caption = 'Mixed Techniques';
    }
    value(4; Defensive)
    {
        Caption = 'Defensive';
    }
    value(5; Aggressive)
    {
        Caption = 'Aggressive';
    }
}
