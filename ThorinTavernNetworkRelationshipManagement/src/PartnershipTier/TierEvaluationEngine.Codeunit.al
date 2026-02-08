namespace Nubimancy.TavernNetwork.PartnershipTier;

using Nubimancy.TavernNetwork.TavernProfile;
using Thorin.TavernNetwork;

codeunit 63000 TierEvaluationEngine
{
    /// Evaluates all tavern customers for tier advancement or demotion.
    procedure EvaluateAllTaverns()
    var
        Customer: Record Customer;
    begin
        Customer.SetRange("Is Tavern", true);
        if Customer.FindSet() then
            repeat
                EvaluateTavern(Customer);
            until Customer.Next() = 0;
    end;

    /// Evaluates a single tavern for tier advancement or demotion.
    procedure EvaluateTavern(var Customer: Record Customer)
    var
        PartnershipTier: Record "Partnership Tier";
        IntEvents: Codeunit IntegrationEvents;
        RecommendedLevel: Enum "Partnership Level";
        CurrentTier: Enum "Partnership Level";
        IsHandled: Boolean;
    begin
        CurrentTier := Customer."Partnership Level";
        IntEvents.OnBeforeEvaluateTavern(Customer."No.", CurrentTier, IsHandled);
        if IsHandled then
            exit;

        RecommendedLevel := DetermineRecommendedLevel(Customer);

        if RecommendedLevel = Customer."Partnership Level" then
            exit;

        if IsAdvancement(Customer."Partnership Level", RecommendedLevel) then
            RecommendAdvancement(Customer, RecommendedLevel)
        else
            RecommendDemotion(Customer, RecommendedLevel);

        IntEvents.OnAfterEvaluateTavern(Customer."No.", CurrentTier, RecommendedLevel);
    end;

    /// Determines the recommended partnership level based on volume, payment, and satisfaction criteria.
    local procedure DetermineRecommendedLevel(Customer: Record Customer): Enum "Partnership Level"
    var
        PartnershipTier: Record "Partnership Tier";
        IntEvents: Codeunit IntegrationEvents;
        BestMatch: Enum "Partnership Level";
        QualificationScore: Decimal;
        IsHandled: Boolean;
    begin
        QualificationScore := 0;
        IntEvents.OnBeforeCalculateTierScore(Customer."No.", QualificationScore, IsHandled);
        if IsHandled then begin
            // Event handler calculated custom score - determine level from it
            BestMatch := "Partnership Level"::Basic;
            if QualificationScore >= 80 then
                BestMatch := "Partnership Level"::Premium
            else if QualificationScore >= 60 then
                BestMatch := "Partnership Level"::Select;
            exit(BestMatch);
        end;

        BestMatch := "Partnership Level"::" ";
        PartnershipTier.SetCurrentKey("Partnership Level");
        PartnershipTier.SetLoadFields("Partnership Level", "Min. Annual Barrels", "Max. Annual Barrels", "Min. Satisfaction Rating");
        if PartnershipTier.FindSet() then
            repeat
                if MeetsTierCriteria(Customer, PartnershipTier) then
                    if PartnershipTier."Partnership Level".AsInteger() > BestMatch.AsInteger() then
                        BestMatch := PartnershipTier."Partnership Level";
            until PartnershipTier.Next() = 0;

        if BestMatch = "Partnership Level"::" " then
            BestMatch := "Partnership Level"::Basic;

        // Calculate qualification score for after event
        QualificationScore := Customer."Annual Barrel Volume" / 10 + Customer."Tavern Satisfaction Rating" * 10;
        IntEvents.OnAfterCalculateTierScore(Customer."No.", QualificationScore);

        exit(BestMatch);
    end;

    /// Checks whether a tavern meets the criteria for a specific partnership tier.
    local procedure MeetsTierCriteria(Customer: Record Customer; PartnershipTier: Record "Partnership Tier"): Boolean
    begin
        if Customer."Annual Barrel Volume" < PartnershipTier."Min. Annual Barrels" then
            exit(false);

        if (PartnershipTier."Max. Annual Barrels" > 0) and
           (Customer."Annual Barrel Volume" > PartnershipTier."Max. Annual Barrels") then
            exit(false);

        if Customer."Tavern Satisfaction Rating" < PartnershipTier."Min. Satisfaction Rating" then
            exit(false);

        exit(true);
    end;

    local procedure IsAdvancement(CurrentLevel: Enum "Partnership Level"; NewLevel: Enum "Partnership Level"): Boolean
    begin
        exit(NewLevel.AsInteger() > CurrentLevel.AsInteger());
    end;

    local procedure RecommendAdvancement(var Customer: Record Customer; NewLevel: Enum "Partnership Level")
    begin
        Message(AdvancementMsg, Customer.Name, NewLevel);
    end;

    local procedure RecommendDemotion(var Customer: Record Customer; NewLevel: Enum "Partnership Level")
    begin
        Message(DemotionMsg, Customer.Name, NewLevel);
    end;

    /// Applies a tier change to the customer record.
    procedure ApplyTierChange(var Customer: Record Customer; NewLevel: Enum "Partnership Level")
    var
        IntEvents: Codeunit IntegrationEvents;
        OldTier: Enum "Partnership Level";
        IsHandled: Boolean;
    begin
        OldTier := Customer."Partnership Level";
        IntEvents.OnBeforeTierChange(Customer, OldTier, NewLevel, IsHandled);
        if IsHandled then
            exit;

        Customer.Validate("Partnership Level", NewLevel);
        Customer.Modify(true);

        IntEvents.OnAfterTierChange(Customer, OldTier, NewLevel);
    end;

    var
        AdvancementMsg: Label 'Tavern ''%1'' is eligible for advancement to %2 tier.', Comment = '%1 = Tavern Name, %2 = New Tier Level';
        DemotionMsg: Label 'Tavern ''%1'' is recommended for demotion to %2 tier. A grace period will apply.', Comment = '%1 = Tavern Name, %2 = New Tier Level';
}
