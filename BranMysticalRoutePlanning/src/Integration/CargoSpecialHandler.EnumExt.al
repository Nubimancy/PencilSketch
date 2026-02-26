namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Extends NimbusSupply's CargoSpecialHandler enum with a living-cargo handler.
/// NimbusSupply fans out to all registered handlers during shipment line confirmation;
/// LivingCargoHandler enforces that a SpeciesCode is present on any line flagged
/// as living cargo before the shipment can be confirmed.
/// </summary>
enumextension 50070 BranCargoHandlers extends CargoSpecialHandler
{
    value(50070; LivingCargo)
    {
        Caption = 'Living Cargo';
        Implementation = ICargoSpecialHandler = LivingCargoHandler;
    }
}
