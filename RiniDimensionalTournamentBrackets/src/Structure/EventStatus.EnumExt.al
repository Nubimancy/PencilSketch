namespace Nubimancy.Tournament.Structure;

using Nubimancy.Exhibition.Event;

/// <summary>
/// Extends EventStatus with tournament-specific lifecycle states for bracket seeding,
/// active tournament rounds, and championship finals management.
/// </summary>
enumextension 53000 RiniEventStatus extends EventStatus
{
    value(53000; BracketSeeding)
    {
        Caption = 'Bracket Seeding';
    }
    value(53001; TournamentActive)
    {
        Caption = 'Tournament Active';
    }
    value(53002; ChampionshipFinals)
    {
        Caption = 'Championship Finals';
    }
}
