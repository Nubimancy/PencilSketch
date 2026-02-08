namespace Nubimancy.SportsBroadcasting.Enums;

enum 55057 EngagementSource
{
    Extensible = true;
    Caption = 'Engagement Source';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; ArenaAttendance)
    {
        Caption = 'Arena Attendance';
    }
    value(2; TavernWatchParty)
    {
        Caption = 'Tavern Watch Party';
    }
    value(3; ScrollNetwork)
    {
        Caption = 'Scroll Network';
    }
    value(4; BroadcastReach)
    {
        Caption = 'Broadcast Reach';
    }
    value(5; LoyaltyRedemption)
    {
        Caption = 'Loyalty Redemption';
    }
}
