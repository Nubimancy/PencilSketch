namespace Nubimancy.PortalShop.Gateway;

enum 61002 "Pickup Status"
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
