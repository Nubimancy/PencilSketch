namespace Nubimancy.FighterProgression.SkillTranslation;

/// <summary>
/// Defines the skill categories for combat skill classification.
/// Used in skill assessment and training recommendation systems.
/// </summary>
enum 54011 SkillCategory
{
    Extensible = true;
    Caption = 'Skill Category';

    value(0; Offensive)
    {
        Caption = 'Offensive';
    }
    value(1; Defensive)
    {
        Caption = 'Defensive';
    }
    value(2; Mobility)
    {
        Caption = 'Mobility';
    }
    value(3; Tactical)
    {
        Caption = 'Tactical';
    }
}
