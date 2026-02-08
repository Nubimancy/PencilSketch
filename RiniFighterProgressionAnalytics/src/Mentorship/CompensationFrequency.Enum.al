namespace Nubimancy.FighterProgression.Mentorship;

/// <summary>
/// Defines the frequency options for mentor compensation payments.
/// Used in mentorship assignment compensation tracking.
/// </summary>
enum 54012 CompensationFrequency
{
    Extensible = true;
    Caption = 'Compensation Frequency';

    value(0; Monthly)
    {
        Caption = 'Monthly';
    }
    value(1; Weekly)
    {
        Caption = 'Weekly';
    }
    value(2; PerSession)
    {
        Caption = 'Per Session';
    }
    value(3; MilestoneBased)
    {
        Caption = 'Milestone-Based';
    }
}
