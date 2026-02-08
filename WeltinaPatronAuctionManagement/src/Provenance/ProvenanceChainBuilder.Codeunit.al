namespace Nubimancy.PatronAuction.Provenance;

using Nubimancy.PatronAuction.Auction;
using Nubimancy.PatronAuction.Sustainability;

codeunit 57020 ProvenanceChainBuilder
{
    /// <summary>
    /// Assembles full provenance documentation for auction lots.
    /// Traces component from creature to buyer through full chain of custody.
    /// Handles multi-creature component batches.
    /// </summary>

    procedure BuildProvenanceForLot(AuctionLot: Record "Auction Lot")
    var
        HarvestingLog: Record "Harvesting Log";
        ComponentProvenance: Record "Component Provenance";
        TotalQty: Decimal;
        NoCertifiedHarvestingRecordsErr: Label 'No certified harvesting records found for %1 %2.', Comment = '%1 = Species Code, %2 = Component Type';
        ViewLotDetailsLbl: Label 'View Lot Details';
        ErrInfo: ErrorInfo;
    begin
        // Find all harvesting logs matching the lot species and component
        HarvestingLog.SetRange("Species Code", AuctionLot."Species Code");
        HarvestingLog.SetRange("Component Type", AuctionLot."Component Type");
        HarvestingLog.SetRange("Sustainability Certified", true);
        if not HarvestingLog.FindSet() then begin
            ErrInfo.Message := StrSubstNo(NoCertifiedHarvestingRecordsErr,
                AuctionLot."Species Code", AuctionLot."Component Type");
            ErrInfo.DetailedMessage := 'Provenance documentation requires certified harvesting records. Ensure harvesting logs are created and certified.';
            ErrInfo.AddAction(ViewLotDetailsLbl, Codeunit::"Provenance Chain Builder", 'ShowLotCard');
            Error(ErrInfo);
        end;

        TotalQty := AuctionLot.Quantity;

        repeat
            ComponentProvenance.Init();
            ComponentProvenance."Lot No." := AuctionLot."Lot No.";
            ComponentProvenance."Harvesting Log Entry No." := HarvestingLog."Entry No.";
            ComponentProvenance."Species Code" := HarvestingLog."Species Code";
            ComponentProvenance."Creature Code" := HarvestingLog."Creature Code";
            ComponentProvenance."Component Type" := HarvestingLog."Component Type";
            ComponentProvenance."Collection Date" := HarvestingLog."Harvest Date";
            ComponentProvenance."Collection Method" := HarvestingLog."Collection Method";
            ComponentProvenance."Origin Region" := HarvestingLog."Origin Region";
            ComponentProvenance."Sustainability Certified" := HarvestingLog."Sustainability Certified";
            ComponentProvenance.Quantity := HarvestingLog.Quantity;
            ComponentProvenance."Provenance Status" := ComponentProvenance."Provenance Status"::Documented;

            if TotalQty > 0 then
                ComponentProvenance."Source Percentage" :=
                    Round(HarvestingLog.Quantity / AuctionLot.Quantity * 100, 0.01);

            ComponentProvenance.Insert(true);
        until HarvestingLog.Next() = 0;
    end;

    procedure CertifyProvenance(LotNo: Code[20])
    var
        ComponentProvenance: Record "Component Provenance";
    begin
        ComponentProvenance.SetRange("Lot No.", LotNo);
        ComponentProvenance.ModifyAll("Provenance Status", ComponentProvenance."Provenance Status"::Certified);
    end;

    procedure TransferProvenance(LotNo: Code[20]; BuyerNo: Code[20]; TransferDate: Date; TransferPrice: Decimal)
    var
        ComponentProvenance: Record "Component Provenance";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeTransferProvenance(LotNo, '', IsHandled);
        if IsHandled then
            exit;

        ComponentProvenance.SetRange("Lot No.", LotNo);
        if ComponentProvenance.FindSet() then
            repeat
                ComponentProvenance."Provenance Status" := ComponentProvenance."Provenance Status"::Transferred;
                ComponentProvenance."Buyer No." := BuyerNo;
                ComponentProvenance."Transfer Date" := TransferDate;
                ComponentProvenance."Transfer Price" := TransferPrice;
                ComponentProvenance.Modify(true);
            until ComponentProvenance.Next() = 0;

        IntEvents.OnAfterTransferProvenance(LotNo, '');
    end;
}
