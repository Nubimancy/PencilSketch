namespace Nubimancy.SportsBroadcasting.Communication;

enum 55005 "Delivery Status"
{
    Extensible = true;
    Caption = 'Delivery Status';

    value(0; Pending)
    {
        Caption = 'Pending';
    }
    value(1; "In Transit")
    {
        Caption = 'In Transit';
    }
    value(2; Delivered)
    {
        Caption = 'Delivered';
    }
    value(3; Failed)
    {
        Caption = 'Failed';
    }
    value(4; "Blocked")
    {
        Caption = 'Blocked';
    }
}
