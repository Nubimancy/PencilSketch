namespace Nubimancy.Supply.Logistics;

/// <summary>Default pass-through handler. Always returns true (no special requirements).</summary>
codeunit 81068 StandardCargoHandler implements ICargoSpecialHandler
{
    procedure ValidateCargo(var ShipmentLine: Record ShipmentLine): Boolean
    begin
        exit(true);
    end;

    procedure GetHandlerName(): Text[50]
    begin
        exit('Standard');
    end;
}
