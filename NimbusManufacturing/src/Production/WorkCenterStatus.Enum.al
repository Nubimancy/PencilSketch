namespace Nubimancy.Manufacturing.Production;

enum 83003 "Work Center Status"
{
    Caption = 'Work Center Status';
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Operational)
    {
        Caption = 'Operational';
    }
    value(2; Maintenance)
    {
        Caption = 'Maintenance';
    }
    value(3; Offline)
    {
        Caption = 'Offline';
    }
}
