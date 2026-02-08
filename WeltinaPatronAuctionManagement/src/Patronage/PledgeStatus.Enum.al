namespace Nubimancy.PatronAuction.Patronage;

enum 57007 PledgeStatus
{
    Extensible = true;
    Caption = 'Pledge Status';

    value(0; Active)
    {
        Caption = 'Active';
    }
    value(1; Fulfilled)
    {
        Caption = 'Fulfilled';
    }
    value(2; Cancelled)
    {
        Caption = 'Cancelled';
    }
    value(3; Overdue)
    {
        Caption = 'Overdue';
    }
}
