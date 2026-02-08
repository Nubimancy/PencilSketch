namespace Nubimancy.CaravanFestival.Opportunity;

using Nubimancy.CaravanFestival.MarketAnalysis;

codeunit 52030 "Opportunity Detection Engine"
{
    /// <summary>
    /// Arbitrage threshold: only opportunities with price differential > 20% are flagged.
    /// This threshold accounts for typical route costs and margin requirements.
    /// </summary>

    var
        ArbitrageThresholdPct: Label '20', Locked = true;
        ArbitrageRecommendation: Label 'Increase %1 shipments on %2 to %3 route (buy at %4, sell at %5).', Comment = '%1 = Category, %2 = Source City, %3 = Target City, %4 = Source Price, %5 = Target Price';
        UnmetDemandRecommendation: Label 'Establish supply route for %1 to %2 (potential market leader position).', Comment = '%1 = Category, %2 = City';
        MarketEntryRecommendation: Label '%1 underserved in %2 (no competitors, %3 demand). Consider market entry.', Comment = '%1 = Category, %2 = City, %3 = Demand Level';

    /// <summary>
    /// Detects price arbitrage opportunities between two cities for all item categories.
    /// Creates TradeOpportunity records for differentials exceeding the 20% threshold.
    /// </summary>
    procedure DetectArbitrageOpportunities(CityCode1: Code[20]; CityCode2: Code[20])
    var
        Market1: Record "City Market Analysis";
        Market2: Record "City Market Analysis";
        MarketEngine: Codeunit "Market Analysis Engine";
        PriceDiffPct: Decimal;
    begin
        Market1.SetRange("City Code", CityCode1);
        Market1.SetLoadFields("Item Category Code");
        if Market1.FindSet() then
            repeat
                PriceDiffPct := MarketEngine.CalculatePriceDifferential(
                    CityCode1, CityCode2, Market1."Item Category Code");

                if PriceDiffPct > 20 then
                    CreateArbitrageOpportunity(CityCode1, CityCode2, Market1."Item Category Code", PriceDiffPct);
            until Market1.Next() = 0;
    end;

    /// <summary>
    /// Identifies unmet demand opportunities: high demand with low supply and no competitors.
    /// </summary>
    procedure DetectUnmetDemandOpportunities(CityCode: Code[20])
    var
        CityMarket: Record "City Market Analysis";
        CompIntel: Record "Competitive Intelligence";
        CompetitorCount: Integer;
    begin
        CityMarket.SetRange("City Code", CityCode);
        CityMarket.SetFilter("Demand Level", '%1|%2', "Market Demand Level"::High, "Market Demand Level"::Medium);
        CityMarket.SetFilter("Supply Level", '%1|%2', "Market Demand Level"::"Very Low", "Market Demand Level"::Low);

        CityMarket.SetLoadFields("Item Category Code", "Demand Level");
        if CityMarket.FindSet() then
            repeat
                CompIntel.SetRange("City Code", CityCode);
                CompIntel.SetRange("Item Category Code", CityMarket."Item Category Code");
                CompIntel.SetRange(Active, true);
                CompetitorCount := CompIntel.Count();

                if CompetitorCount = 0 then
                    CreateUnmetDemandOpportunity(CityCode, CityMarket."Item Category Code", CityMarket."Demand Level")
                else
                    if CompetitorCount <= 1 then
                        CreateMarketEntryOpportunity(CityCode, CityMarket."Item Category Code", CityMarket."Demand Level");
            until CityMarket.Next() = 0;
    end;

    /// <summary>
    /// Runs full opportunity detection across all analyzed city pairs.
    /// </summary>
    procedure RunFullDetection()
    var
        CityMarket1: Record "City Market Analysis";
        CityMarket2: Record "City Market Analysis";
        ProcessedCities: List of [Code[20]];
        CityCode: Code[20];
    begin
        // Detect unmet demand per city
        CityMarket1.SetCurrentKey("City Code", "Item Category Code");
        if CityMarket1.FindSet() then
            repeat
                if not ProcessedCities.Contains(CityMarket1."City Code") then begin
                    DetectUnmetDemandOpportunities(CityMarket1."City Code");
                    ProcessedCities.Add(CityMarket1."City Code");
                end;
            until CityMarket1.Next() = 0;

        // Detect arbitrage between city pairs
        foreach CityCode in ProcessedCities do begin
            CityMarket2.SetCurrentKey("City Code", "Item Category Code");
            if CityMarket2.FindSet() then
                repeat
                    if CityMarket2."City Code" > CityCode then
                        DetectArbitrageOpportunities(CityCode, CityMarket2."City Code");
                until CityMarket2.Next() = 0;
        end;
    end;

    local procedure CreateArbitrageOpportunity(SourceCity: Code[20]; TargetCity: Code[20]; ItemCategoryCode: Code[20]; PriceDiffPct: Decimal)
    var
        TradeOpp: Record "Trade Opportunity";
        Market1: Record "City Market Analysis";
        Market2: Record "City Market Analysis";
        SourcePrice: Decimal;
        TargetPrice: Decimal;
    begin
        Market1.SetRange("City Code", SourceCity);
        Market1.SetRange("Item Category Code", ItemCategoryCode);
        Market1.SetLoadFields("City Code", "Item Category Code");
        if Market1.FindLast() then
            SourcePrice := Market1."Average Price";

        Market2.SetRange("City Code", TargetCity);
        Market2.SetRange("Item Category Code", ItemCategoryCode);
        Market2.SetLoadFields("City Code", "Item Category Code");
        if Market2.FindLast() then
            TargetPrice := Market2."Average Price";

        // Ensure source is the cheaper city
        if SourcePrice > TargetPrice then begin
            SwapCodes(SourceCity, TargetCity);
            SwapDecimals(SourcePrice, TargetPrice);
        end;

        TradeOpp.Init();
        TradeOpp."Opportunity Type" := "Opportunity Type"::"Price Arbitrage";
        TradeOpp.Status := "Opportunity Status"::Identified;
        TradeOpp."Source City Code" := SourceCity;
        TradeOpp."Target City Code" := TargetCity;
        TradeOpp."Item Category Code" := ItemCategoryCode;
        TradeOpp."Source Price" := SourcePrice;
        TradeOpp."Target Price" := TargetPrice;
        TradeOpp."Price Differential Pct" := PriceDiffPct;
        TradeOpp."Identified Date" := Today();
        TradeOpp."Last Evaluated Date" := Today();
        TradeOpp.Description := CopyStr(
            StrSubstNo('Price arbitrage: %1 (%2% differential)', ItemCategoryCode, Round(PriceDiffPct, 1)),
            1, MaxStrLen(TradeOpp.Description));
        TradeOpp."Recommended Action" := CopyStr(
            StrSubstNo(ArbitrageRecommendation, ItemCategoryCode, SourceCity, TargetCity, SourcePrice, TargetPrice),
            1, MaxStrLen(TradeOpp."Recommended Action"));
        TradeOpp.Insert(true);
    end;

    local procedure CreateUnmetDemandOpportunity(CityCode: Code[20]; ItemCategoryCode: Code[20]; DemandLevel: Enum "Market Demand Level")
    var
        TradeOpp: Record "Trade Opportunity";
    begin
        TradeOpp.Init();
        TradeOpp."Opportunity Type" := "Opportunity Type"::"Unmet Demand";
        TradeOpp.Status := "Opportunity Status"::Identified;
        TradeOpp."Target City Code" := CityCode;
        TradeOpp."Item Category Code" := ItemCategoryCode;
        TradeOpp."Demand Level" := DemandLevel;
        TradeOpp."Identified Date" := Today();
        TradeOpp."Last Evaluated Date" := Today();
        TradeOpp.Description := CopyStr(
            StrSubstNo('High demand for %1 in %2, no local suppliers', ItemCategoryCode, CityCode),
            1, MaxStrLen(TradeOpp.Description));
        TradeOpp."Recommended Action" := CopyStr(
            StrSubstNo(UnmetDemandRecommendation, ItemCategoryCode, CityCode),
            1, MaxStrLen(TradeOpp."Recommended Action"));
        TradeOpp.Insert(true);
    end;

    local procedure CreateMarketEntryOpportunity(CityCode: Code[20]; ItemCategoryCode: Code[20]; DemandLevel: Enum "Market Demand Level")
    var
        TradeOpp: Record "Trade Opportunity";
    begin
        TradeOpp.Init();
        TradeOpp."Opportunity Type" := "Opportunity Type"::"Market Entry";
        TradeOpp.Status := "Opportunity Status"::Identified;
        TradeOpp."Target City Code" := CityCode;
        TradeOpp."Item Category Code" := ItemCategoryCode;
        TradeOpp."Demand Level" := DemandLevel;
        TradeOpp."Identified Date" := Today();
        TradeOpp."Last Evaluated Date" := Today();
        TradeOpp.Description := CopyStr(
            StrSubstNo('%1 underserved in %2', ItemCategoryCode, CityCode),
            1, MaxStrLen(TradeOpp.Description));
        TradeOpp."Recommended Action" := CopyStr(
            StrSubstNo(MarketEntryRecommendation, ItemCategoryCode, CityCode, DemandLevel),
            1, MaxStrLen(TradeOpp."Recommended Action"));
        TradeOpp.Insert(true);
    end;

    local procedure SwapCodes(var Code1: Code[20]; var Code2: Code[20])
    var
        Temp: Code[20];
    begin
        Temp := Code1;
        Code1 := Code2;
        Code2 := Temp;
    end;

    local procedure SwapDecimals(var Dec1: Decimal; var Dec2: Decimal)
    var
        Temp: Decimal;
    begin
        Temp := Dec1;
        Dec1 := Dec2;
        Dec2 := Temp;
    end;
}
