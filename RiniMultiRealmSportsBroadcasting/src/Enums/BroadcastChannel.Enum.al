namespace Nubimancy.SportsBroadcasting.Enums;

enum 55051 "Preferred Broadcast Channel"
{
    Extensible = true;
    Caption = 'Preferred Broadcast Channel';

    value(0; Blank)
    {
        Caption = ' ';
    }
    value(1; ScrollNetwork)
    {
        Caption = 'Scroll Network';
    }
    value(2; MagicalCommunication)
    {
        Caption = 'Magical Communication';
    }
    value(3; TavernAnnouncement)
    {
        Caption = 'Tavern Announcement';
    }
    value(4; PortalBroadcast)
    {
        Caption = 'Portal Broadcast';
    }
    value(5; Emergency)
    {
        Caption = 'Emergency';
    }
}
