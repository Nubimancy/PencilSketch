namespace Nubimancy.PatronAuction.Auction;

enum 57002 "Bid Status"
{
    Extensible = true;

    value(0; ' ')
    {
        Caption = ' ';
    }
    value(1; 'Active')
    {
        Caption = 'Active';
    }
    value(2; 'Outbid')
    {
        Caption = 'Outbid';
    }
    value(3; 'Won')
    {
        Caption = 'Won';
    }
    value(4; 'Withdrawn')
    {
        Caption = 'Withdrawn';
    }
}
