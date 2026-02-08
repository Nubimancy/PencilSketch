namespace Nubimancy.PatronAuction.Compliance;

enum 57010 DeliveryFrequency
{
    Extensible = true;
    Caption = 'Delivery Frequency';

    value(0; Monthly)
    {
        Caption = 'Monthly';
    }
    value(1; Quarterly)
    {
        Caption = 'Quarterly';
    }
    value(2; Annually)
    {
        Caption = 'Annually';
    }
}
