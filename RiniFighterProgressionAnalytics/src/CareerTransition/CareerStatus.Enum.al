namespace Nubimancy.FighterProgression.CareerTransition;

/// <summary>
/// Defines the status of a fighter's post-arena career.
/// Used in career transition planning to track fighter status after leaving active competition.
/// </summary>
enum 54001 CareerStatus
{
    Extensible = true;
    Caption = 'Career Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Active)
    {
        Caption = 'Active';
    }
    value(2; Retired)
    {
        Caption = 'Retired';
    }
    value(3; Transitioning)
    {
        Caption = 'Transitioning';
    }
}
