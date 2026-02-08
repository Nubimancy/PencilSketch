namespace Nubimancy.FighterProgression.HealthInjury;

/// <summary>
/// Defines the specific body regions for detailed injury classification and tracking.
/// Used in injury pattern detection and cumulative injury alerts.
/// </summary>
enum 54003 BodyRegion
{
    Extensible = true;
    Caption = 'Body Region';

    value(0; Head)
    {
        Caption = 'Head';
    }
    value(1; Neck)
    {
        Caption = 'Neck';
    }
    value(2; Torso)
    {
        Caption = 'Torso';
    }
    value(3; LeftArm)
    {
        Caption = 'Left Arm';
    }
    value(4; RightArm)
    {
        Caption = 'Right Arm';
    }
    value(5; LeftLeg)
    {
        Caption = 'Left Leg';
    }
    value(6; RightLeg)
    {
        Caption = 'Right Leg';
    }
    value(7; Back)
    {
        Caption = 'Back';
    }
}
