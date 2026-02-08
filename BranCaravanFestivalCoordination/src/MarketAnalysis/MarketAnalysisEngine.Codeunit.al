namespace Nubimancy.CaravanFestival.MarketAnalysis;

using Bran.FestivalCoordination;

codeunit 52000 MarketAnalysisEngine
{
    /// <summary>
    /// Demand level thresholds:
    /// Configured via Market Analysis Setup table.
    /// Default: High >= 80%, Medium >= 50%, Low >= 20%, VeryLow &lt; 20%
    /// </summary>

    var
        MarketSaturatedMsg: Label 'Market for %1 in %2 is highly saturated (%3 competitors, low market share potential).', Comment = '%1 = Category, %2 = City, %3 = Competitor Count';
        MarketUndservedMsg: Label '%1 underserved in %2 (no competitors, %3 demand).', Comment = '%1 = Category, %2 = City, %3 = Demand Level';

    /// <summary>
    /// Analyzes market data for a given city and item category, updating the City Market Analysis record.
    /// </summary>
    procedure AnalyzeCityMarket(CityCode: Code[20]; ItemCategoryCode: Code[20])
    var
        CityMarketAnalysis: Record "City Market Analysis";
    begin
        CityMarketAnalysis.SetRange("City Code", CityCode);
        CityMarketAnalysis.SetRange("Item Category Code", ItemCategoryCode);
        if not CityMarketAnalysis.FindLast() then begin
            CityMarketAnalysis.Init();
            CityMarketAnalysis."City Code" := CityCode;
            CityMarketAnalysis."Item Category Code" := ItemCategoryCode;
        end;

        CityMarketAnalysis."Analysis Date" := Today();
        CityMarketAnalysis."Demand Level" := CalculateDemandLevel(CityMarketAnalysis."Demand Score");

        if CityMarketAnalysis."Entry No." = 0 then
            CityMarketAnalysis.Insert(true)
        else
            CityMarketAnalysis.Modify(true);
    end;

    /// <summary>
    /// Calculates demand level from a demand score (0-100).
    /// Thresholds are read from Market Analysis Setup.
    /// </summary>
    procedure CalculateDemandLevel(DemandScore: Decimal): Enum "Market Demand Level"
    var
        MarketAnalysisSetup: Record MarketAnalysisSetup;
    begin
        MarketAnalysisSetup.GetRecordOnce();

        case true of
            DemandScore >= MarketAnalysisSetup.HighDemandThreshold:
                exit("Market Demand Level"::High);
            DemandScore >= MarketAnalysisSetup.MediumDemandThreshold:
                exit("Market Demand Level"::Medium);
            DemandScore >= MarketAnalysisSetup.LowDemandThreshold:
                exit("Market Demand Level"::Low);
            else
                exit("Market Demand Level"::"Very Low");
        end;
    end;

    /// <summary>
    /// Evaluates market entry viability for a category in a city.
    /// Returns true if the market is not saturated and has demand.
    /// </summary>
    procedure EvaluateMarketEntry(CityCode: Code[20]; ItemCategoryCode: Code[20]): Boolean
    var
        MarketAnalysisSetup: Record MarketAnalysisSetup;
        CityMarketAnalysis: Record "City Market Analysis";
    begin
        MarketAnalysisSetup.GetRecordOnce();

        CityMarketAnalysis.SetRange("City Code", CityCode);
        CityMarketAnalysis.SetRange("Item Category Code", ItemCategoryCode);
        if not CityMarketAnalysis.FindLast() then
            exit(true); // No data means untapped market

        if CityMarketAnalysis."Market Saturation Pct" >= MarketAnalysisSetup.MarketSaturationThreshold then
            exit(false);

        exit(CityMarketAnalysis."Demand Level" in
            ["Market Demand Level"::Medium, "Market Demand Level"::High]);
    end;

    /// <summary>
    /// Calculates price differential percentage between two cities for a category.
    /// Returns the percentage difference relative to the lower price.
    /// </summary>
    procedure CalculatePriceDifferential(CityCode1: Code[20]; CityCode2: Code[20]; ItemCategoryCode: Code[20]): Decimal
    var
        Market1: Record "City Market Analysis";
        Market2: Record "City Market Analysis";
        LowerPrice: Decimal;
    begin
        Market1.SetRange("City Code", CityCode1);
        Market1.SetRange("Item Category Code", ItemCategoryCode);
        if not Market1.FindLast() then
            exit(0);

        Market2.SetRange("City Code", CityCode2);
        Market2.SetRange("Item Category Code", ItemCategoryCode);
        if not Market2.FindLast() then
            exit(0);

        if (Market1."Average Price" = 0) or (Market2."Average Price" = 0) then
            exit(0);

        if Market1."Average Price" < Market2."Average Price" then
            LowerPrice := Market1."Average Price"
        else
            LowerPrice := Market2."Average Price";

        exit(Abs(Market1."Average Price" - Market2."Average Price") / LowerPrice * 100);
    end;

    /// <summary>
    /// Updates city-level market metadata on the City table extension.
    /// </summary>
    procedure UpdateCityMarketMetadata(CityCode: Code[20])
    var
        City: Record City;
        CityMarketAnalysis: Record "City Market Analysis";
        TopCategory: Code[20];
        TopDemandScore: Decimal;
    begin
        if not City.Get(CityCode) then
            exit;

        CityMarketAnalysis.SetRange("City Code", CityCode);
        CityMarketAnalysis.SetLoadFields("Demand Score", "Item Category Code");
        if CityMarketAnalysis.FindSet() then
            repeat
                if CityMarketAnalysis."Demand Score" > TopDemandScore then begin
                    TopDemandScore := CityMarketAnalysis."Demand Score";
                    TopCategory := CityMarketAnalysis."Item Category Code";
                end;
            until CityMarketAnalysis.Next() = 0;

        City."Dominant Demand Category" := TopCategory;
        City."Overall Demand Level" := CalculateDemandLevel(TopDemandScore);
        City."Market Analysis Date" := Today();
        City.Modify(true);
    end;
}
