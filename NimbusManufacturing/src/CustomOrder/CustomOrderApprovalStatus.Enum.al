namespace Nubimancy.Manufacturing.CustomOrder;

enum 83040 CustomOrderApprovalStatus
{
    Extensible = true;
    Caption = 'Custom Order Approval Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Pending)
    {
        Caption = 'Pending';
    }
    value(2; Approved)
    {
        Caption = 'Approved';
    }
    value(3; Rejected)
    {
        Caption = 'Rejected';
    }
}
