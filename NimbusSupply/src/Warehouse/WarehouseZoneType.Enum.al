namespace Nubimancy.Supply.Warehouse;

enum 81030 WarehouseZoneType
{
    Extensible = true;
    Caption = 'Warehouse Zone Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Receiving)
    {
        Caption = 'Receiving';
    }
    value(2; Storage)
    {
        Caption = 'Storage';
    }
    value(3; Picking)
    {
        Caption = 'Picking';
    }
    value(4; Shipping)
    {
        Caption = 'Shipping';
    }
    value(5; ClimateControlled)
    {
        Caption = 'Climate Controlled';
    }
}
