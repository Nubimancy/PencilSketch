namespace Nubimancy.FighterProgression.CareerTransition;

/// <summary>
/// Defines the types of post-arena career roles available to transitioning fighters.
/// Used in placement opportunity matching and career transition planning.
/// </summary>
enum 54000 RoleType
{
    Extensible = true;
    Caption = 'Role Type';

    value(0; Guard)
    {
        Caption = 'Guard';
    }
    value(1; Trainer)
    {
        Caption = 'Trainer';
    }
    value(2; Scout)
    {
        Caption = 'Scout';
    }
    value(3; Administrator)
    {
        Caption = 'Administrator';
    }
}
