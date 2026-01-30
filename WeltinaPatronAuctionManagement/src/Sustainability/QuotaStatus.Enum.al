namespace Nubimancy.PatronAuction.Sustainability;

enum 57003 "Quota Status"
{
    Extensible = true;

    value(0; ' ')
    {
        Caption = ' ';
    }
    value(1; 'Within Limits')
    {
        Caption = 'Within Limits';
    }
    value(2; 'Near Limit')
    {
        Caption = 'Near Limit';
    }
    value(3; 'At Limit')
    {
        Caption = 'At Limit';
    }
    value(4; 'Exceeded')
    {
        Caption = 'Exceeded';
    }
}
