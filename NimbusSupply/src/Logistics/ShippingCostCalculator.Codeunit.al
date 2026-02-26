namespace Nubimancy.Supply.Logistics;

using Nubimancy.Supply.Route;

codeunit 81020 ShippingCostCalculator
{
    procedure CalculateShipmentCost(ShipmentNo: Code[20]): Decimal
    var
        ShipmentHeader: Record "Shipment Header";
        ShipmentLine: Record "Shipment Line";
        RouteHeader: Record "Route Header";
        TotalCost: Decimal;
        Multiplier: Decimal;
    begin
        if not ShipmentHeader.Get(ShipmentNo) then
            exit(0);

        TotalCost := 0;
        ShipmentLine.SetRange("Shipment No.", ShipmentNo);
        ShipmentLine.SetLoadFields("Line Cost");
        if ShipmentLine.FindSet() then
            repeat
                ApplyCargoSpecialHandlers(ShipmentLine);
                TotalCost += ShipmentLine."Line Cost";
            until ShipmentLine.Next() = 0;

        // Apply difficulty multiplier if route is specified
        if ShipmentHeader."Route Code" <> '' then
            if RouteHeader.Get(ShipmentHeader."Route Code") then begin
                RouteHeader.SetLoadFields("Difficulty Level");
                Multiplier := GetDifficultyMultiplier(RouteHeader."Difficulty Level");
                TotalCost := TotalCost * Multiplier;
            end;

        exit(TotalCost);
    end;

    local procedure ApplyCargoSpecialHandlers(var ShipmentLine: Record ShipmentLine)
    var
        HandlerOrdinal: Integer;
        HandlerEnum: Enum CargoSpecialHandler;
        Handler: Interface ICargoSpecialHandler;
    begin
        foreach HandlerOrdinal in Enum::CargoSpecialHandler.Ordinals() do begin
            HandlerEnum := Enum::CargoSpecialHandler.FromInteger(HandlerOrdinal);
            Handler := HandlerEnum;
            Handler.ValidateCargo(ShipmentLine);
        end;
    end;

    procedure GetDifficultyMultiplier(DifficultyLevel: Enum "Route Difficulty Level"): Decimal
    begin
        case DifficultyLevel of
            DifficultyLevel::Easy:
                exit(1.0);
            DifficultyLevel::Moderate:
                exit(1.25);
            DifficultyLevel::Difficult:
                exit(1.5);
            DifficultyLevel::Hazardous:
                exit(2.0);
            DifficultyLevel::Extreme:
                exit(2.5);
            else
                exit(1.0);
        end;
    end;
}
