namespace Nubimancy.CoreFoundation.Cultural;

enum 80007 "Commerce Rule Type"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; TradeRestriction)
    {
        Caption = 'Trade Restriction';
    }
    value(2; CustomsRequirement)
    {
        Caption = 'Customs Requirement';
    }
    value(3; EtiquetteRequirement)
    {
        Caption = 'Etiquette Requirement';
    }
    value(4; LegalFramework)
    {
        Caption = 'Legal Framework';
    }
}
