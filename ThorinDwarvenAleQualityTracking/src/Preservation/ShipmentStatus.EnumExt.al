namespace Nubimancy.AleQuality.Preservation;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Extends NimbusSupply's ShipmentStatus enum with ale preservation alert values.
/// PreservationAlert indicates that a preservation enchantment is approaching expiry;
/// TemperatureBreached indicates the temperature threshold has been exceeded in transit.
/// </summary>
enumextension 62003 ThorinAleShipmentStatus extends ShipmentStatus
{
    value(62003; PreservationAlert)
    {
        Caption = 'Preservation Alert';
    }
    value(62004; TemperatureBreached)
    {
        Caption = 'Temperature Breached';
    }
}
