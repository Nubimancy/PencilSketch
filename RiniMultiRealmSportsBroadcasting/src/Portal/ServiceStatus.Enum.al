namespace Nubimancy.SportsBroadcasting.Portal;

enum 55021 "Service Status"
{
    Extensible = true;
    Caption = 'Service Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Active)
    {
        Caption = 'Active';
    }
    value(2; "Fully Booked")
    {
        Caption = 'Fully Booked';
    }
    value(3; Unavailable)
    {
        Caption = 'Unavailable';
    }
    value(4; "Maintenance")
    {
        Caption = 'Maintenance';
    }
}
