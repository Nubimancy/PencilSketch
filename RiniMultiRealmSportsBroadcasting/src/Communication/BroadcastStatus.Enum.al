namespace Nubimancy.SportsBroadcasting.Communication;

enum 55003 "Broadcast Status"
{
    Extensible = true;
    Caption = 'Broadcast Status';

    value(0; Draft)
    {
        Caption = 'Draft';
    }
    value(1; "Ready to Send")
    {
        Caption = 'Ready to Send';
    }
    value(2; Sending)
    {
        Caption = 'Sending';
    }
    value(3; Sent)
    {
        Caption = 'Sent';
    }
    value(4; "Partially Delivered")
    {
        Caption = 'Partially Delivered';
    }
    value(5; Delivered)
    {
        Caption = 'Delivered';
    }
    value(6; Failed)
    {
        Caption = 'Failed';
    }
}
