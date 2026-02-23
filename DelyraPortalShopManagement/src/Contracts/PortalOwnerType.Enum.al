namespace Nubimancy.PortalShop.Contracts;

enum 61004 PortalOwnerType
{
    Extensible = true;

    value(0; ' ')
    {
        Caption = ' ';
    }
    value(1; 'DelyraOwned')
    {
        Caption = 'Delyra Owned';
    }
    value(2; 'HeroPartner')
    {
        Caption = 'Hero Partner';
    }
    value(3; 'GuildOwned')
    {
        Caption = 'Guild Owned';
    }
    value(4; 'MunicipalPortal')
    {
        Caption = 'Municipal Portal';
    }
    value(5; 'PrivateClient')
    {
        Caption = 'Private Client';
    }
}
