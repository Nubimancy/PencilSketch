namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Implements ICargoSpecialHandler for living-cargo shipment lines.
/// Called by NimbusSupply during shipment line confirmation whenever the
/// CargoSpecialHandler enum value is LivingCargo. Blocks confirmation if
/// a species code has not been provided for the living-cargo line.
///
/// LivingCargo and SpeciesCode are fields added by BranMysticalRoutePlanning's
/// tableextension 50040 on NimbusSupply's ShipmentLine table and are therefore
/// accessible within this extension without an additional dependency.
/// </summary>
codeunit 50071 LivingCargoHandler implements ICargoSpecialHandler
{
    /// <summary>
    /// Validates that a living-cargo shipment line carries a species code.
    /// Returns false (blocking confirmation) if LivingCargo is true but
    /// SpeciesCode is empty. Returns true for all other cases.
    /// </summary>
    procedure ValidateCargo(var ShipmentLine: Record ShipmentLine): Boolean
    begin
        if ShipmentLine.LivingCargo and (ShipmentLine.SpeciesCode = '') then
            Error('Species Code is required for living cargo shipments.');
        exit(true);
    end;

    /// <summary>
    /// Returns the display name for this handler, used in NimbusSupply error messages.
    /// </summary>
    procedure GetHandlerName(): Text[50]
    begin
        exit('Living Cargo');
    end;
}
