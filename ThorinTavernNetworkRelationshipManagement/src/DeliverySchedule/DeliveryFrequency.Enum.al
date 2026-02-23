namespace Nubimancy.TavernNetwork.DeliverySchedule;

enum 63006 DeliveryFrequency
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Weekly)
    {
        Caption = 'Weekly';
    }
    value(2; Biweekly)
    {
        Caption = 'Bi-weekly';
    }
    value(3; Monthly)
    {
        Caption = 'Monthly';
    }
    value(4; Quarterly)
    {
        Caption = 'Quarterly';
    }
    value(5; OnDemand)
    {
        Caption = 'On Demand';
    }
}
