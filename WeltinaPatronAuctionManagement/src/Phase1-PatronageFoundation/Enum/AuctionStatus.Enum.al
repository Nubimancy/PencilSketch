namespace Nubimancy.PatronAuction.Auction;

enum 57001 "Auction Status"
{
    Extensible = true;

    value(0; ' ')
    {
        Caption = ' ';
    }
    value(1; 'Planning')
    {
        Caption = 'Planning';
    }
    value(2; 'Open')
    {
        Caption = 'Open';
    }
    value(3; 'Active')
    {
        Caption = 'Active';
    }
    value(4; 'Closed')
    {
        Caption = 'Closed';
    }
    value(5; 'Settled')
    {
        Caption = 'Settled';
    }
}
