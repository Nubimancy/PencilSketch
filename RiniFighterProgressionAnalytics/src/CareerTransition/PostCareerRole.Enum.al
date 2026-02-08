namespace Nubimancy.FighterProgression.CareerTransition;

/// <summary>
/// Defines post-career roles available to retired or transitioning fighters.
/// Used in career transition planning and placement tracking.
/// </summary>
enum 54001 PostCareerRole
{
    Extensible = true;
    Caption = 'Post-Career Role';

    value(0; Instructor)
    {
        Caption = 'Instructor';
    }
    value(1; Coach)
    {
        Caption = 'Coach';
    }
    value(2; Scout)
    {
        Caption = 'Scout';
    }
    value(3; Commentator)
    {
        Caption = 'Commentator';
    }
    value(4; Administrator)
    {
        Caption = 'Administrator';
    }
    value(5; ArenaManager)
    {
        Caption = 'Arena Manager';
    }
}
