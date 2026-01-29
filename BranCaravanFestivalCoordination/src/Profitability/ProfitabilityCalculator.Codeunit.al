namespace Nubimancy.CaravanFestival.Profitability;

using Nubimancy.CaravanFestival.MarketAnalysis;

codeunit 52020 "Profitability Calculator"
{
    /// <summary>
    /// Profitability formula:
    /// Total Cost = Base Cost x Difficulty Multiplier + Portal Fees + Preservation + Hazard Premium + Customs
    /// Profit = Revenue - Total Cost
    /// Profitability % = Profit / Revenue * 100
    /// </summary>

    var
        ProfitabilityDecliningMsg: Label 'Route %1 profitability declining (%2% to %3% over 3 months).', Comment = '%1 = Route, %2 = Old Pct, %3 = New Pct';
        PortalRouteRecommendation: Label 'Portal route is %1% more profitable than land route.', Comment = '%1 = Difference Pct';

    /// <summary>
    /// Calculates route profitability for a given route, revenue, and cost components.
    /// Creates the RouteProfitability record with full cost breakdown.
    /// </summary>
    procedure CalculateRouteProfitability(RouteCode: Code[20]; Revenue: Decimal; BaseCost: Decimal; DifficultyMultiplier: Decimal; PortalFee: Decimal; PreservationCost: Decimal; HazardPremium: Decimal; CustomsFees: Decimal; IsPortalRoute: Boolean): Integer
    var
        RouteProfitability: Record "Route Profitability";
        TotalCost: Decimal;
    begin
        if IsPortalRoute then
            TotalCost := PortalFee  // Portal: fixed cost, no difficulty multiplier
        else
            TotalCost := BaseCost * DifficultyMultiplier + HazardPremium + PreservationCost + CustomsFees;

        RouteProfitability.Init();
        RouteProfitability."Route Code" := RouteCode;
        RouteProfitability.Revenue := Revenue;
        RouteProfitability."Total Cost" := TotalCost;
        RouteProfitability.Profit := Revenue - TotalCost;
        if Revenue <> 0 then
            RouteProfitability."Profitability Pct" := (Revenue - TotalCost) / Revenue * 100
        else
            RouteProfitability."Profitability Pct" := 0;
        RouteProfitability."Base Cost" := BaseCost;
        RouteProfitability."Difficulty Multiplier" := DifficultyMultiplier;
        RouteProfitability."Portal Fee" := PortalFee;
        RouteProfitability."Preservation Cost" := PreservationCost;
        RouteProfitability."Hazard Premium" := HazardPremium;
        RouteProfitability."Customs Fees" := CustomsFees;
        RouteProfitability."Calculation Date" := Today();
        RouteProfitability."Period Start Date" := CalcDate('<-CM>', Today());
        RouteProfitability."Period End Date" := CalcDate('<CM>', Today());
        RouteProfitability."Is Portal Route" := IsPortalRoute;

        // Determine trend
        UpdateTrendDirection(RouteProfitability);

        RouteProfitability.Insert(true);

        // Create cost component breakdown
        CreateCostComponents(RouteProfitability);

        exit(RouteProfitability."Entry No.");
    end;

    /// <summary>
    /// Compares portal vs. land route profitability and returns the percentage advantage of the better option.
    /// Positive = portal is better; Negative = land is better.
    /// </summary>
    procedure ComparePortalVsLand(LandProfitPct: Decimal; PortalProfitPct: Decimal): Decimal
    begin
        exit(PortalProfitPct - LandProfitPct);
    end;

    /// <summary>
    /// Analyzes the 90-day rolling window for route profitability trending.
    /// Returns the trend direction.
    /// </summary>
    procedure AnalyzeRollingTrend(RouteCode: Code[20]): Integer
    var
        RouteProfitability: Record "Route Profitability";
        FirstPct: Decimal;
        LastPct: Decimal;
        RecordCount: Integer;
    begin
        // 0 = Stable, 1 = Improving, -1 = Declining
        RouteProfitability.SetRange("Route Code", RouteCode);
        RouteProfitability.SetFilter("Calculation Date", '%1..%2', CalcDate('<-90D>', Today()), Today());
        RouteProfitability.SetCurrentKey("Route Code", "Period Start Date");

        if RouteProfitability.Count() < 2 then
            exit(0); // Not enough data

        RouteProfitability.FindFirst();
        FirstPct := RouteProfitability."Profitability Pct";
        RouteProfitability.FindLast();
        LastPct := RouteProfitability."Profitability Pct";

        if LastPct > FirstPct + 2 then
            exit(1)  // Improving
        else
            if LastPct < FirstPct - 2 then
                exit(-1)  // Declining
            else
                exit(0);  // Stable
    end;

    /// <summary>
    /// Calculates break-even revenue for a route given its cost structure.
    /// </summary>
    procedure CalculateBreakEvenRevenue(BaseCost: Decimal; DifficultyMultiplier: Decimal; PortalFee: Decimal; PreservationCost: Decimal; HazardPremium: Decimal; CustomsFees: Decimal; IsPortalRoute: Boolean): Decimal
    begin
        if IsPortalRoute then
            exit(PortalFee)
        else
            exit(BaseCost * DifficultyMultiplier + HazardPremium + PreservationCost + CustomsFees);
    end;

    local procedure UpdateTrendDirection(var RouteProfitability: Record "Route Profitability")
    var
        PrevEntry: Record "Route Profitability";
    begin
        PrevEntry.SetRange("Route Code", RouteProfitability."Route Code");
        PrevEntry.SetFilter("Calculation Date", '%1..%2', CalcDate('<-90D>', Today()), Today());
        if PrevEntry.FindLast() then begin
            RouteProfitability."Previous Period Pct" := PrevEntry."Profitability Pct";
            if RouteProfitability."Profitability Pct" > PrevEntry."Profitability Pct" + 2 then
                RouteProfitability."Trend Direction" := RouteProfitability."Trend Direction"::Improving
            else
                if RouteProfitability."Profitability Pct" < PrevEntry."Profitability Pct" - 2 then
                    RouteProfitability."Trend Direction" := RouteProfitability."Trend Direction"::Declining
                else
                    RouteProfitability."Trend Direction" := RouteProfitability."Trend Direction"::Stable;
        end;
    end;

    local procedure CreateCostComponents(RouteProfitability: Record "Route Profitability")
    var
        CostComponent: Record "Route Cost Component";
        TotalCost: Decimal;
    begin
        TotalCost := RouteProfitability."Total Cost";
        if TotalCost = 0 then
            exit;

        if not RouteProfitability."Is Portal Route" then begin
            InsertCostComponent(RouteProfitability, "Cost Component Type"::"Base Shipping",
                'Base shipping cost', RouteProfitability."Base Cost" * RouteProfitability."Difficulty Multiplier", TotalCost);
            InsertCostComponent(RouteProfitability, "Cost Component Type"::"Hazard Premium",
                'Captain hazard premium', RouteProfitability."Hazard Premium", TotalCost);
            InsertCostComponent(RouteProfitability, "Cost Component Type"::Preservation,
                'Goods preservation', RouteProfitability."Preservation Cost", TotalCost);
            if RouteProfitability."Customs Fees" > 0 then
                InsertCostComponent(RouteProfitability, "Cost Component Type"::"Customs Fee",
                    'Border customs fees', RouteProfitability."Customs Fees", TotalCost);
        end else
            InsertCostComponent(RouteProfitability, "Cost Component Type"::"Portal Fee",
                'Portal transportation fee', RouteProfitability."Portal Fee", TotalCost);
    end;

    local procedure InsertCostComponent(RouteProfitability: Record "Route Profitability"; ComponentType: Enum "Cost Component Type"; Desc: Text[100]; Amount: Decimal; TotalCost: Decimal)
    var
        CostComponent: Record "Route Cost Component";
    begin
        CostComponent.Init();
        CostComponent."Route Profitability Entry No." := RouteProfitability."Entry No.";
        CostComponent."Route Code" := RouteProfitability."Route Code";
        CostComponent."Component Type" := ComponentType;
        CostComponent.Description := Desc;
        CostComponent.Amount := Amount;
        if TotalCost <> 0 then
            CostComponent."Cost Pct of Total" := Amount / TotalCost * 100;
        CostComponent."Calculation Date" := Today();
        CostComponent.Insert(true);
    end;
}
