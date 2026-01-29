namespace Nubimancy.Exhibition.Event;

enum 82001 RegistrationStatus
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Pending)
    {
        Caption = 'Pending';
    }
    value(2; Confirmed)
    {
        Caption = 'Confirmed';
    }
    value(3; Waitlisted)
    {
        Caption = 'Waitlisted';
    }
    value(4; Cancelled)
    {
        Caption = 'Cancelled';
    }
    value(5; Completed)
    {
        Caption = 'Completed';
    }
}
