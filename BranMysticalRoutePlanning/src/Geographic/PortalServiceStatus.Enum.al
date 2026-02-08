namespace Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Status values for portal services.
/// </summary>
enum 50001 PortalServiceStatus
{
    Extensible = true;
    Caption = 'Portal Service Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Active)
    {
        Caption = 'Active';
    }
    value(2; Maintenance)
    {
        Caption = 'Maintenance';
    }
    value(3; Offline)
    {
        Caption = 'Offline';
    }
    value(4; CapacityFull)
    {
        Caption = 'Capacity Full';
    }
}
