namespace Nubimancy.SportsBroadcasting.Communication;

enum 55003 BroadcastStatus
{
    Extensible = true;
    Caption = 'Broadcast Status';

    value(0; Draft)
    {
        Caption = 'Draft';
    }
    value(1; ReadyToSend)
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
    value(4; PartiallyDelivered)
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
