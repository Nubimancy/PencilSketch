namespace Nubimancy.TavernNetwork.DeliverySchedule;

enum 63007 ForwardDeliveryOrderStatus
{
    Extensible = true;

    value(0; Open)
    {
        Caption = 'Open';
    }
    value(1; Assigned)
    {
        Caption = 'Assigned';
    }
    value(2; InTransit)
    {
        Caption = 'In Transit';
    }
    value(3; Delivered)
    {
        Caption = 'Delivered';
    }
    value(4; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
