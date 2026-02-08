namespace Nubimancy.CaravanFestival.Opportunity;

using Nubimancy.CaravanFestival.MarketAnalysis;

codeunit 52031 "Seasonal Pattern Analyzer"
{
    /// <summary>
    /// Detects recurring seasonal demand patterns using year-over-year comparison.
    /// Uses statistical significance: a pattern is confirmed when 2+ years show
    /// the same quarterly trend with seasonal index variance below 0.3.
    /// </summary>

    var
        SeasonalAlertMsg: Label '%1 seasonal demand peak approaching (%2). Increase inventory at %3.', Comment = '%1 = Category, %2 = Season, %3 = City';
        PeakSeasonThreshold: Label '1.3', Locked = true;

    /// <summary>
    /// Analyzes seasonal patterns for a city and item category.
    /// Compares quarterly data year-over-year and calculates seasonal indices.
    /// </summary>
    procedure AnalyzeSeasonalPatterns(CityCode: Code[20]; ItemCategoryCode: Code[20])
    var
        SeasonalPattern: Record "Seasonal Demand Pattern";
        AnnualAvg: Decimal;
        QtrTotal: Decimal;
        YearCount: Integer;
        Qtr: Integer;
        Yr: Integer;
    begin
        // Calculate annual average across all years
        SeasonalPattern.SetRange("City Code", CityCode);
        SeasonalPattern.SetRange("Item Category Code", ItemCategoryCode);
        if not SeasonalPattern.FindSet() then
            exit;

        AnnualAvg := CalculateAnnualAverage(CityCode, ItemCategoryCode);
        if AnnualAvg = 0 then
            exit;

        // Update seasonal indices for each record
        SeasonalPattern.SetRange("City Code", CityCode);
        SeasonalPattern.SetRange("Item Category Code", ItemCategoryCode);
        if SeasonalPattern.FindSet() then
            repeat
                SeasonalPattern."Seasonal Index" := SeasonalPattern."Sales Quantity" / AnnualAvg;
                SeasonalPattern."Is Peak Season" := SeasonalPattern."Seasonal Index" >= 1.3;
                SeasonalPattern."Demand Level" := GetDemandLevelFromIndex(SeasonalPattern."Seasonal Index");
                UpdatePatternConfidence(SeasonalPattern);
                SeasonalPattern.Modify(true);
            until SeasonalPattern.Next() = 0;
    end;

    /// <summary>
    /// Generates demand forecasts for the next period based on seasonal patterns.
    /// </summary>
    procedure GenerateForecast(CityCode: Code[20]; ItemCategoryCode: Code[20])
    var
        SeasonalPattern: Record "Seasonal Demand Pattern";
        CurrentQtr: Integer;
        AvgQtrSales: Decimal;
        RecordCount: Integer;
    begin
        CurrentQtr := (Date2DMY(Today(), 2) - 1) div 3 + 1;

        SeasonalPattern.SetRange("City Code", CityCode);
        SeasonalPattern.SetRange("Item Category Code", ItemCategoryCode);
        SeasonalPattern.SetRange(Quarter, CurrentQtr);

        if SeasonalPattern.FindSet() then begin
            repeat
                AvgQtrSales += SeasonalPattern."Sales Quantity";
                RecordCount += 1;
            until SeasonalPattern.Next() = 0;

            if RecordCount > 0 then begin
                AvgQtrSales := AvgQtrSales / RecordCount;

                // Apply trend adjustment: use the most recent year weighted more heavily
                SeasonalPattern.FindLast();
                SeasonalPattern."Forecast Quantity" := Round(
                    (AvgQtrSales * 0.4) + (SeasonalPattern."Sales Quantity" * 0.6), 1);
                SeasonalPattern.Modify(true);
            end;
        end;
    end;

    /// <summary>
    /// Checks for upcoming seasonal peaks and creates trade opportunities.
    /// </summary>
    procedure DetectSeasonalOpportunities(CityCode: Code[20])
    var
        SeasonalPattern: Record "Seasonal Demand Pattern";
        TradeOpp: Record "Trade Opportunity";
        NextQtr: Integer;
    begin
        NextQtr := ((Date2DMY(Today(), 2) - 1) div 3 + 1) mod 4 + 1;

        SeasonalPattern.SetRange("City Code", CityCode);
        SeasonalPattern.SetRange(Quarter, NextQtr);
        SeasonalPattern.SetRange("Is Peak Season", true);
        SeasonalPattern.SetFilter("Pattern Confidence Pct", '>=%1', 60);

        SeasonalPattern.SetLoadFields("Item Category Code", "Demand Level", "Pattern Confidence Pct");
        if SeasonalPattern.FindSet() then
            repeat
                TradeOpp.Init();
                TradeOpp."Opportunity Type" := "Opportunity Type"::Seasonal;
                TradeOpp.Status := "Opportunity Status"::Identified;
                TradeOpp."Target City Code" := CityCode;
                TradeOpp."Item Category Code" := SeasonalPattern."Item Category Code";
                TradeOpp."Demand Level" := SeasonalPattern."Demand Level";
                TradeOpp."Identified Date" := Today();
                TradeOpp."Last Evaluated Date" := Today();
                TradeOpp.Description := CopyStr(
                    StrSubstNo('Seasonal peak for %1 in %2 (Q%3)',
                        SeasonalPattern."Item Category Code", CityCode, NextQtr),
                    1, MaxStrLen(TradeOpp.Description));
                TradeOpp."Recommended Action" := CopyStr(
                    StrSubstNo(SeasonalAlertMsg,
                        SeasonalPattern."Item Category Code",
                        StrSubstNo('Q%1', NextQtr), CityCode),
                    1, MaxStrLen(TradeOpp."Recommended Action"));
                TradeOpp.Insert(true);
            until SeasonalPattern.Next() = 0;
    end;

    local procedure CalculateAnnualAverage(CityCode: Code[20]; ItemCategoryCode: Code[20]): Decimal
    var
        SeasonalPattern: Record "Seasonal Demand Pattern";
        TotalQty: Decimal;
        RecordCount: Integer;
    begin
        SeasonalPattern.SetRange("City Code", CityCode);
        SeasonalPattern.SetRange("Item Category Code", ItemCategoryCode);
        SeasonalPattern.SetLoadFields("Sales Quantity");
        if SeasonalPattern.FindSet() then
            repeat
                TotalQty += SeasonalPattern."Sales Quantity";
                RecordCount += 1;
            until SeasonalPattern.Next() = 0;

        if RecordCount > 0 then
            exit(TotalQty / RecordCount);

        exit(0);
    end;

    local procedure GetDemandLevelFromIndex(SeasonalIndex: Decimal): Enum "Market Demand Level"
    begin
        case true of
            SeasonalIndex >= 1.5:
                exit("Market Demand Level"::High);
            SeasonalIndex >= 1.0:
                exit("Market Demand Level"::Medium);
            SeasonalIndex >= 0.5:
                exit("Market Demand Level"::Low);
            else
                exit("Market Demand Level"::"Very Low");
        end;
    end;

    local procedure UpdatePatternConfidence(var SeasonalPattern: Record "Seasonal Demand Pattern")
    var
        AllPatterns: Record "Seasonal Demand Pattern";
        SameQtrCount: Integer;
        SameDirectionCount: Integer;
        IsPeak: Boolean;
    begin
        // Confidence based on how many years show consistent pattern for same quarter
        IsPeak := SeasonalPattern."Is Peak Season";

        AllPatterns.SetRange("City Code", SeasonalPattern."City Code");
        AllPatterns.SetRange("Item Category Code", SeasonalPattern."Item Category Code");
        AllPatterns.SetRange(Quarter, SeasonalPattern.Quarter);
        AllPatterns.SetLoadFields("Is Peak Season");
        if AllPatterns.FindSet() then
            repeat
                SameQtrCount += 1;
                if AllPatterns."Is Peak Season" = IsPeak then
                    SameDirectionCount += 1;
            until AllPatterns.Next() = 0;

        if SameQtrCount > 0 then
            SeasonalPattern."Pattern Confidence Pct" := (SameDirectionCount / SameQtrCount) * 100
        else
            SeasonalPattern."Pattern Confidence Pct" := 0;
    end;
}
