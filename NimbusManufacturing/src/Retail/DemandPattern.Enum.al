namespace Nubimancy.Manufacturing.Retail;

enum 83060 DemandPattern
{
    Extensible = true;
    Caption = 'Demand Pattern';

    value(0; Low)
    {
        Caption = 'Low';
    }
    value(1; Medium)
    {
        Caption = 'Medium';
    }
    value(2; High)
    {
        Caption = 'High';
    }
    value(3; Seasonal)
    {
        Caption = 'Seasonal';
    }
}
