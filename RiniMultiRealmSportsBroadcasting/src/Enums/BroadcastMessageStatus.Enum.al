namespace Nubimancy.SportsBroadcasting.Enums;

enum 55050 "Broadcast Message Status"
{
    Extensible = true;
    Caption = 'Broadcast Message Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Draft)
    {
        Caption = 'Draft';
    }
    value(2; Queued)
    {
        Caption = 'Queued';
    }
    value(3; "In Transit")
    {
        Caption = 'In Transit';
    }
    value(4; Delivered)
    {
        Caption = 'Delivered';
    }
    value(5; Failed)
    {
        Caption = 'Failed';
    }
    value(6; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
