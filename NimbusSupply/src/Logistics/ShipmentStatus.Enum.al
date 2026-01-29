namespace Nubimancy.Supply.Logistics;

enum 81003 "Shipment Status"
{
    Caption = 'Shipment Status';
    Extensible = true;

    value(0; "Planned")
    {
        Caption = 'Planned';
    }
    value(1; "In Transit")
    {
        Caption = 'In Transit';
    }
    value(2; "Delayed")
    {
        Caption = 'Delayed';
    }
    value(3; "Delivered")
    {
        Caption = 'Delivered';
    }
    value(4; "Cancelled")
    {
        Caption = 'Cancelled';
    }
}
