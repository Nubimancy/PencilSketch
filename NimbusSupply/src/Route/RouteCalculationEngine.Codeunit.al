namespace Nubimancy.Supply.Route;

using Nubimancy.Supply.Setup;

/// <summary>
/// Provides route calculation functionality including cost and difficulty calculations.
/// </summary>
codeunit 81010 RouteCalculationEngine
{
    /// <summary>
    /// Calculates and updates the total distance and transit time for a route from its segments.
    /// Sets the overall difficulty to the maximum segment difficulty.
    /// </summary>
    /// <param name="RouteCode">The code of the route to calculate totals for.</param>
    procedure CalculateRouteTotals(RouteCode: Code[20])
    var
        RouteHeader: Record RouteHeader;
        RouteSegment: Record RouteSegment;
        IntEvents: Codeunit IntegrationEvents;
        TotalDistance: Decimal;
        TotalTransitTime: Decimal;
        MaxDifficulty: Enum RouteDifficultyLevel;
        MaxDifficultyValue: Integer;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCalculateRouteTotals(RouteCode, IsHandled);
        if IsHandled then
            exit;

        if not RouteHeader.Get(RouteCode) then
            exit;

        TotalDistance := 0;
        TotalTransitTime := 0;
        MaxDifficultyValue := 0;

        RouteSegment.SetRange("Route Code", RouteCode);
        RouteSegment.SetLoadFields("Distance (km)", "Transit Time (Hours)", "Difficulty Level");
        if RouteSegment.FindSet() then
            repeat
                TotalDistance += RouteSegment."Distance (km)";
                TotalTransitTime += RouteSegment."Transit Time (Hours)";

                if RouteSegment."Difficulty Level".AsInteger() > MaxDifficultyValue then begin
                    MaxDifficultyValue := RouteSegment."Difficulty Level".AsInteger();
                    MaxDifficulty := RouteSegment."Difficulty Level";
                end;
            until RouteSegment.Next() = 0;

        RouteHeader."Distance (km)" := TotalDistance;
        RouteHeader."Estimated Transit Time (Hours)" := TotalTransitTime;
        RouteHeader."Difficulty Level" := MaxDifficulty;
        RouteHeader.Modify();

        IntEvents.OnAfterCalculateRouteTotals(RouteHeader);
    end;

    /// <summary>
    /// Returns the cost multiplier for a given difficulty level.
    /// </summary>
    /// <param name="DifficultyLevel">The difficulty level to get the multiplier for.</param>
    /// <returns>The cost multiplier: Easy=1.0, Moderate=1.25, Difficult=1.5, Hazardous=2.0, Extreme=2.5</returns>
    procedure GetCostMultiplier(DifficultyLevel: Enum RouteDifficultyLevel): Decimal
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

    /// <summary>
    /// Calculates the total cost for a route by applying the difficulty multiplier to the base cost.
    /// </summary>
    /// <param name="RouteCode">The code of the route to calculate cost for.</param>
    /// <param name="BaseCost">The base cost before applying difficulty multiplier.</param>
    /// <returns>The calculated route cost with difficulty multiplier applied.</returns>
    procedure CalculateRouteCost(RouteCode: Code[20]; BaseCost: Decimal): Decimal
    var
        RouteHeader: Record RouteHeader;
        IntEvents: Codeunit IntegrationEvents;
        CostMultiplier: Decimal;
        CalculatedCost: Decimal;
        IsHandled: Boolean;
    begin
        CalculatedCost := BaseCost;
        IntEvents.OnBeforeCalculateRouteCost(RouteCode, CalculatedCost, IsHandled);
        if IsHandled then
            exit(CalculatedCost);

        if not RouteHeader.Get(RouteCode) then
            exit(BaseCost);

        RouteHeader.SetLoadFields("Difficulty Level");
        CostMultiplier := GetCostMultiplier(RouteHeader."Difficulty Level");
        CalculatedCost := BaseCost * CostMultiplier;

        IntEvents.OnAfterCalculateRouteCost(RouteCode, CalculatedCost);
        exit(CalculatedCost);
    end;
}
