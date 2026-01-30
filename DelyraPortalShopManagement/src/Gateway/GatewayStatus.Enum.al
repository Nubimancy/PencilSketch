namespace Nubimancy.PortalShop.Gateway;

enum 61000 "Gateway Status"
{
    Extensible = true;

    value(0; ' ')
    {
        Caption = ' ';
    }
    value(1; 'Operational')
    {
        Caption = 'Operational';
    }
    value(2; 'Maintenance')
    {
        Caption = 'Maintenance';
    }
    value(3; 'Offline')
    {
        Caption = 'Offline';
    }
    value(4; 'Emergency')
    {
        Caption = 'Emergency';
    }
}
