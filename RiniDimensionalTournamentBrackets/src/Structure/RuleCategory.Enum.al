namespace Nubimancy.Tournament.Structure;

enum 53011 RuleCategory
{
    Extensible = true;

    value(0; Blank)
    {
        Caption = ' ';
    }
    value(1; TechniqueRestriction)
    {
        Caption = 'Technique Restriction';
    }
    value(2; WeightClassModifier)
    {
        Caption = 'Weight Class Modifier';
    }
    value(3; ScoringModifier)
    {
        Caption = 'Scoring Modifier';
    }
    value(4; Environmental)
    {
        Caption = 'Environmental';
    }
    value(5; Cultural)
    {
        Caption = 'Cultural';
    }
    value(6; Timing)
    {
        Caption = 'Timing';
    }
}
