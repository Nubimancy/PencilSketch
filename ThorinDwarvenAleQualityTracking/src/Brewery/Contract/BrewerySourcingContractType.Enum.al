namespace Nubimancy.AleQuality.Brewery;

enum 62004 BrewerySourcingContractType
{
    Caption = 'Brewery Sourcing Contract Type';
    Extensible = true;

    value(0; Standard)
    {
        Caption = 'Standard';
    }
    value(1; Preferred)
    {
        Caption = 'Preferred';
    }
    value(2; Exclusive)
    {
        Caption = 'Exclusive';
    }
    value(3; Seasonal)
    {
        Caption = 'Seasonal';
    }
    value(4; LimitedEdition)
    {
        Caption = 'Limited Edition';
    }
}
