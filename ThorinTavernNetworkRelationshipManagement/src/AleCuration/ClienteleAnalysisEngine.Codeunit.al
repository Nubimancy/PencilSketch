namespace Nubimancy.TavernNetwork.AleCuration;

using Nubimancy.TavernNetwork.TavernProfile;
using Thorin.TavernNetwork;

codeunit 63001 ClienteleAnalysisEngine
{
    /// Generates ale curation recommendations for all taverns in the network.
    procedure AnalyzeAllTaverns()
    var
        Customer: Record Customer;
    begin
        Customer.SetRange("Is Tavern", true);
        Customer.SetLoadFields("No.", "Is Tavern", "Clientele Demographic", "Cultural Context");
        if Customer.FindSet() then
            repeat
                AnalyzeTavern(Customer);
            until Customer.Next() = 0;
    end;

    /// Generates ale curation recommendations for a single tavern.
    procedure AnalyzeTavern(Customer: Record Customer)
    var
        Recommendation: Record "Ale Curation Recommendation";
        Item: Record Item;
        IntEvents: Codeunit IntegrationEvents;
        TempItem: Record Item temporary;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeAnalyzeClientele(Customer."No.", IsHandled);
        if IsHandled then
            exit;

        Item.SetRange(Blocked, false);
        Item.SetLoadFields("No.", "Blocked", Description);
        if Item.FindSet() then
            repeat
                if ShouldRecommendAle(Customer, Item) then begin
                    CreateRecommendation(Customer, Item);
                    TempItem.TransferFields(Item);
                    TempItem.Insert();
                end;
            until Item.Next() = 0;

        IntEvents.OnAfterAnalyzeClientele(Customer."No.", TempItem);
    end;

    /// Evaluates whether an ale should be recommended for a tavern based on clientele demographics, cultural context, and sales patterns.
    local procedure ShouldRecommendAle(Customer: Record Customer; Item: Record Item): Boolean
    var
        TavernAlePreference: Record "Tavern Ale Preference";
        CulturalScore: Decimal;
    begin
        // Skip if already an active preference
        TavernAlePreference.SetRange("Customer No.", Customer."No.");
        TavernAlePreference.SetRange("Item No.", Item."No.");
        TavernAlePreference.SetRange("Preference Type", TavernAlePreference."Preference Type"::Recommended);
        if not TavernAlePreference.IsEmpty() then
            exit(false);

        // Skip if explicitly excluded
        TavernAlePreference.SetRange("Preference Type", TavernAlePreference."Preference Type"::Excluded);
        if not TavernAlePreference.IsEmpty() then
            exit(false);

        CulturalScore := CalculateCulturalAlignmentScore(Customer, Item);
        exit(CulturalScore >= MinCulturalScoreThreshold());
    end;

    /// Calculates a cultural alignment score between a tavern's clientele and an ale item.
    procedure CalculateCulturalAlignmentScore(Customer: Record Customer; Item: Record Item): Decimal
    var
        IntEvents: Codeunit IntegrationEvents;
        Score: Decimal;
        RecommendationScore: Decimal;
        IsHandled: Boolean;
    begin
        RecommendationScore := 0;
        IntEvents.OnBeforeGenerateRecommendation(Customer."No.", Item."No.", RecommendationScore, IsHandled);
        if IsHandled then
            exit(RecommendationScore);

        Score := 5.0; // Base score

        // Clientele demographic alignment adds to score
        if Customer."Clientele Demographic" <> Customer."Clientele Demographic"::" " then
            Score += 1.0;

        // Cultural context adds relevance
        if Customer."Cultural Context" <> '' then
            Score += 1.0;

        // Historical sales velocity boosts alignment
        Score += GetHistoricalSalesBoost(Customer."No.", Item."No.");

        if Score > 10.0 then
            Score := 10.0;

        RecommendationScore := Score;
        IntEvents.OnAfterGenerateRecommendation(Customer."No.", Item."No.", RecommendationScore);
        exit(RecommendationScore);
    end;

    local procedure GetHistoricalSalesBoost(CustomerNo: Code[20]; ItemNo: Code[20]): Decimal
    var
        TavernAlePreference: Record "Tavern Ale Preference";
    begin
        TavernAlePreference.SetRange("Customer No.", CustomerNo);
        TavernAlePreference.SetRange("Item No.", ItemNo);
        TavernAlePreference.SetRange("Preference Type", TavernAlePreference."Preference Type"::Historical);
        if TavernAlePreference.FindFirst() then begin
            if TavernAlePreference."Sales Velocity" > 2.0 then
                exit(2.0);
            if TavernAlePreference."Sales Velocity" > 1.0 then
                exit(1.0);
        end;
        exit(0);
    end;

    local procedure CreateRecommendation(Customer: Record Customer; Item: Record Item)
    var
        Recommendation: Record "Ale Curation Recommendation";
        IntEvents: Codeunit IntegrationEvents;
        SelectionCount: Integer;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCreateCuratedSelection(Customer."No.", IsHandled);
        if IsHandled then
            exit;

        Recommendation.Init();
        Recommendation."Customer No." := Customer."No.";
        Recommendation."Item No." := Item."No.";
        Recommendation."Recommendation Date" := Today();
        Recommendation.Status := Recommendation.Status::Pending;
        Recommendation."Recommendation Type" := Recommendation."Recommendation Type"::Add;
        Recommendation."Cultural Alignment Score" := CalculateCulturalAlignmentScore(Customer, Item);
        Recommendation.Rationale := StrSubstNo(RecommendationRationaleMsg, Item.Description, Customer.Name);
        Recommendation.Insert(true);

        SelectionCount := 1;
        IntEvents.OnAfterCreateCuratedSelection(Customer."No.", SelectionCount);
    end;

    local procedure MinCulturalScoreThreshold(): Decimal
    begin
        exit(6.0);
    end;

    var
        RecommendationRationaleMsg: Label 'Ale ''%1'' recommended for tavern ''%2'' based on clientele analysis and cultural alignment.', Comment = '%1 = Item Description, %2 = Customer Name';
}
