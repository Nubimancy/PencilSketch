namespace Nubimancy.PortalShop.Gateway;

enum 61001 "Portal Transfer Status"
{
    Extensible = true;

    value(0; ' ')
    {
        Caption = ' ';
    }
    value(1; 'Requested')
    {
        Caption = 'Requested';
    }
    value(2; 'Scheduled')
    {
        Caption = 'Scheduled';
    }
    value(3; 'In Transit')
    {
        Caption = 'In Transit';
    }
    value(4; 'Completed')
    {
        Caption = 'Completed';
    }
    value(5; 'Failed')
    {
        Caption = 'Failed';
    }
}
