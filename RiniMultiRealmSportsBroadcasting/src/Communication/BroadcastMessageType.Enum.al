namespace Nubimancy.SportsBroadcasting.Communication;

enum 55000 "Broadcast Message Type"
{
    Extensible = true;
    Caption = 'Broadcast Message Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Match Result")
    {
        Caption = 'Match Result';
    }
    value(2; "Ranking Update")
    {
        Caption = 'Ranking Update';
    }
    value(3; "Season Standings")
    {
        Caption = 'Season Standings';
    }
    value(4; "Schedule Change")
    {
        Caption = 'Schedule Change';
    }
    value(5; "Emergency Communication")
    {
        Caption = 'Emergency Communication';
    }
    value(6; "Fighter News")
    {
        Caption = 'Fighter News';
    }
    value(7; "Qualification Announcement")
    {
        Caption = 'Qualification Announcement';
    }
    value(8; "Career Milestone")
    {
        Caption = 'Career Milestone';
    }
    value(9; "General Announcement")
    {
        Caption = 'General Announcement';
    }
}
