namespace Nubimancy.FighterProgression.HealthInjury;

/// <summary>
/// Defines the classification of injury types based on their nature and onset.
/// Used in injury tracking and pattern detection for fighter health management.
/// </summary>
enum 54002 InjuryType
{
    Extensible = true;
    Caption = 'Injury Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Acute)
    {
        Caption = 'Acute';
    }
    value(2; Chronic)
    {
        Caption = 'Chronic';
    }
    value(3; Overuse)
    {
        Caption = 'Overuse';
    }
}
