namespace Nubimancy.SportsBroadcasting.Communication;

enum 55000 BroadcastMessageType
{
    Extensible = true;
    Caption = 'Broadcast Message Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; MatchResult)
    {
        Caption = 'Match Result';
    }
    value(2; RankingUpdate)
    {
        Caption = 'Ranking Update';
    }
    value(3; SeasonStandings)
    {
        Caption = 'Season Standings';
    }
    value(4; ScheduleChange)
    {
        Caption = 'Schedule Change';
    }
    value(5; EmergencyCommunication)
    {
        Caption = 'Emergency Communication';
    }
    value(6; FighterNews)
    {
        Caption = 'Fighter News';
    }
    value(7; QualificationAnnouncement)
    {
        Caption = 'Qualification Announcement';
    }
    value(8; CareerMilestone)
    {
        Caption = 'Career Milestone';
    }
    value(9; GeneralAnnouncement)
    {
        Caption = 'General Announcement';
    }
}
