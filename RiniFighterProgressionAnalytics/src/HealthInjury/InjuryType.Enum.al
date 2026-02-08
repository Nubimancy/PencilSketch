namespace Nubimancy.FighterProgression.HealthInjury;

/// <summary>
/// Defines the specific types of injuries for medical vocabulary classification.
/// Used in injury tracking and pattern detection for fighter health management.
/// </summary>
enum 54002 InjuryType
{
    Extensible = true;
    Caption = 'Injury Type';

    value(0; Fracture)
    {
        Caption = 'Fracture';
    }
    value(1; Sprain)
    {
        Caption = 'Sprain';
    }
    value(2; Strain)
    {
        Caption = 'Strain';
    }
    value(3; Laceration)
    {
        Caption = 'Laceration';
    }
    value(4; Contusion)
    {
        Caption = 'Contusion';
    }
    value(5; Concussion)
    {
        Caption = 'Concussion';
    }
    value(6; Dislocation)
    {
        Caption = 'Dislocation';
    }
    value(7; Other)
    {
        Caption = 'Other';
    }
}
