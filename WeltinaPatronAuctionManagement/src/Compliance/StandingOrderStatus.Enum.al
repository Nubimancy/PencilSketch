namespace Nubimancy.PatronAuction.Compliance;

enum 57011 StandingOrderStatus
{
    Extensible = true;
    Caption = 'Standing Order Status';

    value(0; Active)
    {
        Caption = 'Active';
    }
    value(1; Suspended)
    {
        Caption = 'Suspended';
    }
    value(2; Cancelled)
    {
        Caption = 'Cancelled';
    }
    value(3; Completed)
    {
        Caption = 'Completed';
    }
}
