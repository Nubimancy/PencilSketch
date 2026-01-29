namespace Nubimancy.CaravanFestival.MarketAnalysis;

enum 52004 "Cost Component Type"
{
    Extensible = true;
    Caption = 'Cost Component Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Base Shipping")
    {
        Caption = 'Base Shipping';
    }
    value(2; "Captain Pay")
    {
        Caption = 'Captain Pay';
    }
    value(3; Preservation)
    {
        Caption = 'Preservation';
    }
    value(4; "Portal Fee")
    {
        Caption = 'Portal Fee';
    }
    value(5; "Hazard Premium")
    {
        Caption = 'Hazard Premium';
    }
    value(6; "Customs Fee")
    {
        Caption = 'Customs Fee';
    }
    value(7; Other)
    {
        Caption = 'Other';
    }
}
