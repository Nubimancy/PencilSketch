namespace Nubimancy.Supply.Logistics;

/// <summary>
/// Defines status values for shipment tracking.
/// </summary>
enum 81003 ShipmentStatus
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Planned)
    {
        Caption = 'Planned';
    }
    value(2; InTransit)
    {
        Caption = 'In Transit';
    }
    value(3; Delivered)
    {
        Caption = 'Delivered';
    }
    value(4; Delayed)
    {
        Caption = 'Delayed';
    }
    value(5; Failed)
    {
        Caption = 'Failed';
    }
}
