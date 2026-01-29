namespace Nubimancy.SportsBroadcasting.Enums;

enum 55054 "Portal Reservation Status"
{
    Extensible = true;
    Caption = 'Portal Reservation Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Requested)
    {
        Caption = 'Requested';
    }
    value(2; Confirmed)
    {
        Caption = 'Confirmed';
    }
    value(3; Waitlisted)
    {
        Caption = 'Waitlisted';
    }
    value(4; Transported)
    {
        Caption = 'Transported';
    }
    value(5; Cancelled)
    {
        Caption = 'Cancelled';
    }
    value(6; "No Show")
    {
        Caption = 'No Show';
    }
}
