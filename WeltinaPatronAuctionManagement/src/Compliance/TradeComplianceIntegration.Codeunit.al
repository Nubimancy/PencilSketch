namespace Nubimancy.PatronAuction.Compliance;

using Nubimancy.PatronAuction.Auction;
using Nubimancy.PatronAuction.Sustainability;

codeunit 57040 "Trade Compliance Integration"
{
    /// <summary>
    /// Integrates with Nimbus Core Trade Compliance Engine for ethical restriction enforcement.
    /// Handles Delyra's Art of Facts authentication partnership.
    /// Manages standing orders for institutional buyers.
    /// </summary>

    procedure ValidateAuctionLotCompliance(AuctionLot: Record "Auction Lot"): Boolean
    var
        HarvestingQuota: Record "Harvesting Quota";
        EthicalStandardsProhibitTradeErr: Label 'Weltina''s ethical standards prohibit trade in %1 components (%2: %3 status).', Comment = '%1 = Species Code, %2 = Species Code, %3 = Conservation Priority';
        EthicalStandardsProhibitEndangeredErr: Label 'Weltina''s ethical standards prohibit trade in Endangered Creature Parts (%1: Endangered status).', Comment = '%1 = Species Code';
    begin
        // Check ethical restrictions on species
        HarvestingQuota.SetRange("Species Code", AuctionLot."Species Code");
        HarvestingQuota.SetRange("Component Type", AuctionLot."Component Type");
        if HarvestingQuota.FindFirst() then begin
            if HarvestingQuota.Prohibited then
                Error(EthicalStandardsProhibitTradeErr,
                    AuctionLot."Species Code",
                    AuctionLot."Species Code",
                    HarvestingQuota."Conservation Priority");

            if HarvestingQuota."Conservation Priority" = HarvestingQuota."Conservation Priority"::Endangered then
                Error(EthicalStandardsProhibitEndangeredErr,
                    AuctionLot."Species Code");
        end;

        exit(true);
    end;

    procedure ValidateStandingOrderCompliance(StandingOrder: Record "Standing Order"): Boolean
    var
        HarvestingQuota: Record "Harvesting Quota";
    begin
        HarvestingQuota.SetRange("Species Code", StandingOrder."Species Code");
        HarvestingQuota.SetRange("Component Type", StandingOrder."Component Type");
        if HarvestingQuota.FindFirst() then begin
            if HarvestingQuota.Prohibited then begin
                StandingOrder."Ethical Restriction Check" :=
                    StrSubstNo('BLOCKED: %1 trade prohibited', StandingOrder."Species Code");
                StandingOrder."Compliance Verified" := false;
                StandingOrder.Modify(true);
                exit(false);
            end;
        end;

        StandingOrder."Compliance Verified" := true;
        StandingOrder."Ethical Restriction Check" := 'Passed';
        StandingOrder.Modify(true);
        exit(true);
    end;

    procedure AllocateToStandingOrder(StandingOrder: Record "Standing Order"; AvailableQty: Decimal): Decimal
    var
        RemainingNeed: Decimal;
        AllocatedQty: Decimal;
    begin
        if StandingOrder.Status <> StandingOrder.Status::Active then
            exit(0);

        if not StandingOrder."Compliance Verified" then
            exit(0);

        RemainingNeed := StandingOrder."Quantity Per Period" - StandingOrder."Quantity Fulfilled";
        if RemainingNeed <= 0 then
            exit(0);

        if AvailableQty >= RemainingNeed then
            AllocatedQty := RemainingNeed
        else
            AllocatedQty := AvailableQty;

        StandingOrder."Quantity Fulfilled" += AllocatedQty;
        StandingOrder.Modify(true);

        exit(AllocatedQty);
    end;

    procedure SetProhibitedSpeciesQuota(SpeciesCode: Code[20]; Reason: Text[250])
    var
        HarvestingQuota: Record "Harvesting Quota";
        QuotaEnforcer: Codeunit "Sustainability Quota Enforcer";
    begin
        HarvestingQuota.SetRange("Species Code", SpeciesCode);
        if HarvestingQuota.FindSet() then
            repeat
                HarvestingQuota.Prohibited := true;
                QuotaEnforcer.AdjustQuota(HarvestingQuota, 0, Reason);
            until HarvestingQuota.Next() = 0;
    end;
}
