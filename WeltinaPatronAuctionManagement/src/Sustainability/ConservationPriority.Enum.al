namespace Nubimancy.PatronAuction.Sustainability;

enum 57008 ConservationPriority
{
    Extensible = true;
    Caption = 'Conservation Priority';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Low)
    {
        Caption = 'Low';
    }
    value(2; Moderate)
    {
        Caption = 'Moderate';
    }
    value(3; High)
    {
        Caption = 'High';
    }
    value(4; Critical)
    {
        Caption = 'Critical';
    }
    value(5; Endangered)
    {
        Caption = 'Endangered';
    }
}
