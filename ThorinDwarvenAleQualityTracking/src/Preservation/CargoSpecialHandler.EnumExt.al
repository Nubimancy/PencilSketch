namespace Nubimancy.AleQuality.Preservation;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Extends NimbusSupply's CargoSpecialHandler enum with an enchanted barrel handler.
/// NimbusSupply fans out to all registered handlers during shipment line confirmation;
/// AlePreservationHandler warns when a preservation enchantment may expire before the
/// optimal delivery window for the line.
/// </summary>
enumextension 62070 ThorinAleCargoHandlers extends CargoSpecialHandler
{
    value(62070; EnchantedBarrel)
    {
        Caption = 'Enchanted Barrel';
        Implementation = ICargoSpecialHandler = AlePreservationHandler;
    }
}
