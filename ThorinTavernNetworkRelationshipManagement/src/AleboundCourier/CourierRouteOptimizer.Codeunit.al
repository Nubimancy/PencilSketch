namespace Nubimancy.TavernNetwork.AleboundCourier;

using Thorin.TavernNetwork;

codeunit 63003 CourierRouteOptimizer
{
    /// Analyzes territory balance across all Alebound Couriers and suggests reassignments.
    procedure AnalyzeTerritoryBalance()
    var
        Resource: Record Resource;
        IntEvents: Codeunit IntegrationEvents;
        AvgTaverns: Decimal;
        TotalCouriers: Integer;
        TotalTaverns: Integer;
        TotalDistance: Decimal;
        StopCount: Integer;
        IsHandled: Boolean;
    begin
        Resource.SetRange("Is Alebound Courier", true);
        Resource.SetLoadFields("Taverns in Territory");
        if Resource.FindSet() then begin
            repeat
                TotalCouriers += 1;
                TotalTaverns += Resource."Taverns in Territory";
            until Resource.Next() = 0;

            if TotalCouriers > 0 then
                AvgTaverns := TotalTaverns / TotalCouriers;

            Resource.SetLoadFields("Taverns in Territory", "Name", "Courier Territory");
            Resource.FindSet();
            repeat
                IntEvents.OnBeforeOptimizeRoute(Resource."No.", IsHandled);
                if not IsHandled then begin
                    if IsOverloaded(Resource, AvgTaverns) then
                        SuggestRebalance(Resource, AvgTaverns);
                end;
                TotalDistance := Resource."Taverns in Territory" * 10; // Placeholder
                StopCount := Resource."Taverns in Territory";
                IntEvents.OnAfterOptimizeRoute(Resource."No.", TotalDistance, StopCount);
            until Resource.Next() = 0;
        end;
    end;

    /// Evaluates whether a courier is overloaded compared to the network average.
    local procedure IsOverloaded(Resource: Record Resource; AvgTaverns: Decimal): Boolean
    begin
        exit(Resource."Taverns in Territory" > (AvgTaverns * 1.3)); // 30% above average threshold
    end;

    /// Suggests rebalancing for an overloaded courier territory.
    local procedure SuggestRebalance(Resource: Record Resource; AvgTaverns: Decimal)
    var
        ExcessTaverns: Integer;
    begin
        ExcessTaverns := Resource."Taverns in Territory" - Round(AvgTaverns, 1, '=');
        Message(RebalanceSuggestionMsg, Resource.Name, ExcessTaverns, Resource."Courier Territory");
    end;

    /// Checks if a courier has required certification for a territory.
    procedure HasRequiredCertification(Resource: Record Resource; RequiredCert: Enum "Courier Certification"): Boolean
    begin
        exit(Resource."Courier Certification".AsInteger() >= RequiredCert.AsInteger());
    end;

    /// Suggests training needs for a courier who needs a higher certification.
    procedure SuggestTraining(Resource: Record Resource; RequiredCert: Enum "Courier Certification")
    begin
        if not HasRequiredCertification(Resource, RequiredCert) then
            Message(TrainingSuggestionMsg, Resource.Name, RequiredCert);
    end;

    /// Identifies shared route opportunities with Bran's Caravan Captains.
    procedure IdentifySharedRoutes()
    var
        Resource: Record Resource;
    begin
        Resource.SetRange("Is Alebound Courier", true);
        Resource.SetRange("Cross-Trained Caravan", false);
        Resource.SetLoadFields("Name", "Courier Territory");
        if Resource.FindSet() then
            repeat
                Message(SharedRouteMsg, Resource.Name, Resource."Courier Territory");
            until Resource.Next() = 0;
    end;

    var
        RebalanceSuggestionMsg: Label 'Courier ''%1'' is overloaded. Suggest reassigning %2 taverns from territory ''%3'' to balance workload.', Comment = '%1 = Courier Name, %2 = Excess Count, %3 = Territory';
        TrainingSuggestionMsg: Label 'Courier ''%1'' needs %2 certification for the assigned territory.', Comment = '%1 = Courier Name, %2 = Required Certification';
        SharedRouteMsg: Label 'Courier ''%1'' in territory ''%2'' may benefit from cross-training with Bran Caravan Captains for shared routes.', Comment = '%1 = Courier Name, %2 = Territory';
}
