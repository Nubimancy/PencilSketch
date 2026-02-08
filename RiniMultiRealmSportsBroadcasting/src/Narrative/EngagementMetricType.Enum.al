namespace Nubimancy.SportsBroadcasting.Narrative;

enum 55032 EngagementMetricType
{
    Extensible = true;
    Caption = 'Engagement Metric Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; EventAttendance)
    {
        Caption = 'Event Attendance';
    }
    value(2; BroadcastViewership)
    {
        Caption = 'Broadcast Viewership';
    }
    value(3; TavernWatchParty)
    {
        Caption = 'Tavern Watch Party';
    }
    value(4; SocialEngagement)
    {
        Caption = 'Social Engagement';
    }
    value(5; MerchandiseSales)
    {
        Caption = 'Merchandise Sales';
    }
    value(6; SeasonTicketRenewals)
    {
        Caption = 'Season Ticket Renewals';
    }
}
