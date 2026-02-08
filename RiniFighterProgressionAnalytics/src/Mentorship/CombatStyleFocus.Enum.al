namespace Nubimancy.FighterProgression.Mentorship;

/// <summary>
/// Defines the combat style focus areas for mentorship assignments.
/// Used to match mentors with mentees based on specialized combat training.
/// </summary>
enum 54002 CombatStyleFocus
{
    Extensible = true;
    Caption = 'Combat Style Focus';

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
