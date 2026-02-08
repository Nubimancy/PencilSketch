namespace Nubimancy.SportsBroadcasting.Portal;

enum 55023 ReservationStatus
{
    Extensible = true;
    Caption = 'Reservation Status';

    value(0; Draft)
    {
        Caption = 'Draft';
    }
    value(1; Pending)
    {
        Caption = 'Pending';
    }
    value(2; Confirmed)
    {
        Caption = 'Confirmed';
    }
    value(3; "In Progress")
    {
        Caption = 'In Progress';
    }
    value(4; Completed)
    {
        Caption = 'Completed';
    }
    value(5; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
