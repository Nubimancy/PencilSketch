namespace Nubimancy.AleQuality.BarrelTracking;

using Nubimancy.Supply.Warehouse;

/// <summary>
/// Extends NimbusSupply's WarehouseZone with ale-specific storage fields.
/// TemperatureZoneCode classifies the climate zone for ale storage; PreservationEnchantmentActive
/// flags zones with active preservation magic; MaxAleStackHeight enforces safe barrel stacking limits.
/// </summary>
tableextension 62043 ThorinAleWarehouseZone extends WarehouseZone
{
    fields
    {
        field(62043; TemperatureZoneCode; Code[10])
        {
            Caption = 'Temperature Zone Code';
            DataClassification = CustomerContent;
        }
        field(62044; PreservationEnchantmentActive; Boolean)
        {
            Caption = 'Preservation Enchantment Active';
            DataClassification = CustomerContent;
        }
        field(62045; MaxAleStackHeight; Integer)
        {
            Caption = 'Max Ale Stack Height';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
    }
}
