namespace Nubimancy.EnchantmentRefreshServices.Integration;

enum 60014 InboundServiceRequestType
{
    Caption = 'Inbound Service Request Type';
    Extensible = true;

    value(0; BarrelReEnchantment)
    {
        Caption = 'Barrel Re-Enchantment';
    }
    value(1; ScrollPreservationRefresh)
    {
        Caption = 'Scroll Preservation Refresh';
    }
    value(2; ComponentProvenanceAuth)
    {
        Caption = 'Component Provenance Authentication';
    }
    value(3; HazardousCargoWarding)
    {
        Caption = 'Hazardous Cargo Warding';
    }
    value(4; Other)
    {
        Caption = 'Other';
    }
}
