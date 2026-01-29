namespace Nubimancy.CaravanFestival.MarketAnalysis;

enum 52003 "Opportunity Type"
{
    Extensible = true;
    Caption = 'Opportunity Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Price Arbitrage")
    {
        Caption = 'Price Arbitrage';
    }
    value(2; "Unmet Demand")
    {
        Caption = 'Unmet Demand';
    }
    value(3; "Market Entry")
    {
        Caption = 'Market Entry';
    }
    value(4; "Seasonal")
    {
        Caption = 'Seasonal';
    }
    value(5; Partnership)
    {
        Caption = 'Partnership';
    }
}
