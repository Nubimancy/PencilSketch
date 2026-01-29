namespace Nubimancy.SportsBroadcasting.Enums;

enum 55055 "Attendee Tier"
{
    Extensible = true;
    Caption = 'Attendee Tier';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Fighter)
    {
        Caption = 'Fighter';
    }
    value(2; Judge)
    {
        Caption = 'Judge';
    }
    value(3; VIP)
    {
        Caption = 'VIP';
    }
    value(4; "Season Ticket Holder")
    {
        Caption = 'Season Ticket Holder';
    }
    value(5; "Loyalty Member")
    {
        Caption = 'Loyalty Member';
    }
    value(6; "General Public")
    {
        Caption = 'General Public';
    }
}
