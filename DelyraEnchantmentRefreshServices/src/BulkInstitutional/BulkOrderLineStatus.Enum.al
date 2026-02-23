namespace Nubimancy.EnchantRefresh.BulkInstitutional;

enum 60017 BulkOrderLineStatus
{
    Extensible = true;
    Caption = 'Bulk Order Line Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Pending)
    {
        Caption = 'Pending';
    }
    value(2; PartiallyFulfilled)
    {
        Caption = 'Partially Fulfilled';
    }
    value(3; Fulfilled)
    {
        Caption = 'Fulfilled';
    }
    value(4; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
