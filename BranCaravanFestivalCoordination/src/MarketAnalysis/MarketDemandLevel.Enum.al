namespace Nubimancy.CaravanFestival.MarketAnalysis;

enum 52000 "Market Demand Level"
{
    Extensible = true;
    Caption = 'Market Demand Level';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Very Low")
    {
        Caption = 'Very Low';
    }
    value(2; Low)
    {
        Caption = 'Low';
    }
    value(3; Medium)
    {
        Caption = 'Medium';
    }
    value(4; High)
    {
        Caption = 'High';
    }
}
