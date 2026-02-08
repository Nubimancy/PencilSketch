namespace Nubimancy.CaravanFestival.MarketAnalysis;

enum 52004 CostComponentType
{
    Extensible = true;
    Caption = 'Cost Component Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; BaseShipping)
    {
        Caption = 'Base Shipping';
    }
    value(2; CaptainPay)
    {
        Caption = 'Captain Pay';
    }
    value(3; Preservation)
    {
        Caption = 'Preservation';
    }
    value(4; PortalFee)
    {
        Caption = 'Portal Fee';
    }
    value(5; HazardPremium)
    {
        Caption = 'Hazard Premium';
    }
    value(6; CustomsFee)
    {
        Caption = 'Customs Fee';
    }
    value(7; Other)
    {
        Caption = 'Other';
    }
}
