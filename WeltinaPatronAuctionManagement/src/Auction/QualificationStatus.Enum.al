namespace Nubimancy.PatronAuction.Auction;

enum 57011 "Qualification Status"
{
    Extensible = true;
    Caption = 'Qualification Status';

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
    value(3; Blocked)
    {
        Caption = 'Blocked';
    }
}
