namespace Nubimancy.EnchantmentRefreshServices.Integration;

enum 60015 InboundServiceRequestStatus
{
    Caption = 'Inbound Service Request Status';
    Extensible = true;

    value(0; New)
    {
        Caption = 'New';
    }
    value(1; Acknowledged)
    {
        Caption = 'Acknowledged';
    }
    value(2; InProgress)
    {
        Caption = 'In Progress';
    }
    value(3; Completed)
    {
        Caption = 'Completed';
    }
    value(4; Rejected)
    {
        Caption = 'Rejected';
    }
    value(5; OnHold)
    {
        Caption = 'On Hold';
    }
}
