namespace Nubimancy.Supply.Logistics;

/// <summary>
/// Implemented by extensions that provide special cargo handling validation.
/// NimbusSupply fans out to all registered CargoSpecialHandler enum values during
/// shipment line confirmation. Extensions register by extending CargoSpecialHandler.
/// </summary>
interface ICargoSpecialHandler
{
    /// <summary>
    /// Called during shipment line confirmation. Return false to block confirmation.
    /// </summary>
    procedure ValidateCargo(var ShipmentLine: Record ShipmentLine): Boolean;
    /// <summary>Returns a display name for this handler type (used in error messages).</summary>
    procedure GetHandlerName(): Text[50];
}
