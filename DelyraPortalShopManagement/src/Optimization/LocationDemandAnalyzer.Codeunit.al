namespace Nubimancy.PortalShop.Optimization;

codeunit 61003 "Location Demand Analyzer"
{
    Caption = 'Location Demand Analyzer';

    procedure AnalyzeDemandForLocation(LocationCode: Code[10]; PeriodStartDate: Date; PeriodEndDate: Date)
    var
        LocationDemandProfile: Record "Location Demand Profile";
        ItemCategory: Record "Item Category";
    begin
        if ItemCategory.FindSet() then
            repeat
                CalculateDemandProfile(LocationCode, ItemCategory.Code, PeriodStartDate, PeriodEndDate);
            until ItemCategory.Next() = 0;
    end;

    procedure CalculateDemandProfile(LocationCode: Code[10]; ItemCategoryCode: Code[20]; PeriodStartDate: Date; PeriodEndDate: Date)
    var
        LocationDemandProfile: Record "Location Demand Profile";
    begin
        LocationDemandProfile.Init();
        LocationDemandProfile."Location Code" := LocationCode;
        LocationDemandProfile."Item Category Code" := ItemCategoryCode;
        LocationDemandProfile."Period Start Date" := PeriodStartDate;
        LocationDemandProfile."Period End Date" := PeriodEndDate;
        LocationDemandProfile."Total Sales Qty" := GetSalesQtyForPeriod(LocationCode, ItemCategoryCode, PeriodStartDate, PeriodEndDate);
        LocationDemandProfile."Total Sales Amount" := GetSalesAmountForPeriod(LocationCode, ItemCategoryCode, PeriodStartDate, PeriodEndDate);
        LocationDemandProfile."Demand Trend Pct" := CalculateTrendPct(LocationCode, ItemCategoryCode, PeriodStartDate, PeriodEndDate);
        LocationDemandProfile.Insert(true);
    end;

    procedure GenerateRebalancingRecommendations()
    var
        LocationDemandProfile: Record "Location Demand Profile";
        AvgDemand: Decimal;
        LocationCount: Integer;
    begin
        LocationDemandProfile.SetRange("Rebalance Recommended", false);
        LocationDemandProfile.SetFilter("Demand Trend Pct", '>%1|<%2', 20, -20);
        if LocationDemandProfile.FindSet() then
            repeat
                LocationDemandProfile."Rebalance Recommended" := true;
                LocationDemandProfile."Recommended Qty Adjustment" := CalculateRebalanceQty(LocationDemandProfile);
                LocationDemandProfile.Modify();
            until LocationDemandProfile.Next() = 0;
    end;

    local procedure GetSalesQtyForPeriod(LocationCode: Code[10]; ItemCategoryCode: Code[20]; StartDate: Date; EndDate: Date): Decimal
    begin
        // Integration point: query Value Entry or Sales Invoice Lines filtered by location and category
        exit(0);
    end;

    local procedure GetSalesAmountForPeriod(LocationCode: Code[10]; ItemCategoryCode: Code[20]; StartDate: Date; EndDate: Date): Decimal
    begin
        // Integration point: query Value Entry or Sales Invoice Lines filtered by location and category
        exit(0);
    end;

    local procedure CalculateTrendPct(LocationCode: Code[10]; ItemCategoryCode: Code[20]; PeriodStartDate: Date; PeriodEndDate: Date): Decimal
    var
        PriorPeriodDays: Integer;
        PriorStart: Date;
        PriorEnd: Date;
        CurrentQty: Decimal;
        PriorQty: Decimal;
    begin
        PriorPeriodDays := PeriodEndDate - PeriodStartDate;
        PriorEnd := PeriodStartDate - 1;
        PriorStart := PriorEnd - PriorPeriodDays;

        CurrentQty := GetSalesQtyForPeriod(LocationCode, ItemCategoryCode, PeriodStartDate, PeriodEndDate);
        PriorQty := GetSalesQtyForPeriod(LocationCode, ItemCategoryCode, PriorStart, PriorEnd);

        if PriorQty = 0 then
            exit(0);

        exit(((CurrentQty - PriorQty) / PriorQty) * 100);
    end;

    local procedure CalculateRebalanceQty(LocationDemandProfile: Record "Location Demand Profile"): Decimal
    begin
        // Positive trend = needs more stock, negative = reduce stock
        if LocationDemandProfile."Demand Trend Pct" > 0 then
            exit(Round(LocationDemandProfile."Total Sales Qty" * LocationDemandProfile."Demand Trend Pct" / 100, 1))
        else
            exit(Round(LocationDemandProfile."Total Sales Qty" * LocationDemandProfile."Demand Trend Pct" / 100, 1));
    end;
}
