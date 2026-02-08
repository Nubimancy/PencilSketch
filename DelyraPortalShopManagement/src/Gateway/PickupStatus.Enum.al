namespace Nubimancy.PortalShop.Gateway;

enum 61002 PickupStatus
{
    Extensible = true;

    value(0; ' ')
    {
        Caption = ' ';
    }
    value(1; 'Scheduled')
    {
        Caption = 'Scheduled';
    }
    value(2; 'Ready')
    {
        Caption = 'Ready';
    }
    value(3; 'Collected')
    {
        Caption = 'Collected';
    }
    value(4; 'Expired')
    {
        Caption = 'Expired';
    }
}
