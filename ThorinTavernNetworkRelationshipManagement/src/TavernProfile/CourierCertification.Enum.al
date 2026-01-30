namespace Nubimancy.TavernNetwork.TavernProfile;

enum 63002 "Courier Certification"
{
    Extensible = true;
    Caption = 'Courier Certification';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Standard)
    {
        Caption = 'Standard';
    }
    value(2; HazardousRoute)
    {
        Caption = 'Hazardous Route';
    }
    value(3; PortalDelivery)
    {
        Caption = 'Portal Delivery';
    }
    value(4; PremiumService)
    {
        Caption = 'Premium Service';
    }
}
