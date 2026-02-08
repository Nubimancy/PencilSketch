namespace Nubimancy.FighterProgression.SkillTranslation;

/// <summary>
/// Defines the arena compatibility levels for skill translation analysis.
/// Used in arena adaptation and skill gap analysis.
/// </summary>
enum 54013 ArenaCompatibility
{
    Extensible = true;
    Caption = 'Arena Compatibility';

    value(0; Strong)
    {
        Caption = 'Strong';
    }
    value(1; Moderate)
    {
        Caption = 'Moderate';
    }
    value(2; Weak)
    {
        Caption = 'Weak';
    }
}
