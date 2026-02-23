namespace Nubimancy.EnchantRefresh.BulkInstitutional;

enum 60016 BulkOrderStatus
{
    Extensible = true;
    Caption = 'Bulk Order Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Draft)
    {
        Caption = 'Draft';
    }
    value(2; Confirmed)
    {
        Caption = 'Confirmed';
    }
    value(3; InProgress)
    {
        Caption = 'In Progress';
    }
    value(4; Fulfilled)
    {
        Caption = 'Fulfilled';
    }
    value(5; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
