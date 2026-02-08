namespace Nubimancy.Tournament.Qualification;

enum 53030 EntryType
{
    Extensible = true;

    value(0; Blank)
    {
        Caption = ' ';
    }
    value(1; MatchResult)
    {
        Caption = 'Match Result';
    }
    value(2; TournamentPlacement)
    {
        Caption = 'Tournament Placement';
    }
    value(3; Bonus)
    {
        Caption = 'Bonus';
    }
    value(4; WildcardInvitation)
    {
        Caption = 'Wildcard Invitation';
    }
}
