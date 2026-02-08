namespace Nubimancy.FighterProgression.HealthInjury;

/// <summary>
/// Defines the major body regions for injury classification and tracking.
/// Used in injury pattern detection and cumulative injury alerts.
/// </summary>
enum 54003 BodyRegion
{
    Extensible = true;
    Caption = 'Body Region';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Head)
    {
        Caption = 'Head';
    }
    value(2; Torso)
    {
        Caption = 'Torso';
    }
    value(3; UpperLimb)
    {
        Caption = 'Upper Limb';
    }
    value(4; LowerLimb)
    {
        Caption = 'Lower Limb';
    }
}
