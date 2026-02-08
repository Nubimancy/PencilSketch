namespace Nubimancy.CaravanFestival.MarketAnalysis;

enum 52003 OpportunityType
{
    Extensible = true;
    Caption = 'Opportunity Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; PriceArbitrage)
    {
        Caption = 'Price Arbitrage';
    }
    value(2; UnmetDemand)
    {
        Caption = 'Unmet Demand';
    }
    value(3; MarketEntry)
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
