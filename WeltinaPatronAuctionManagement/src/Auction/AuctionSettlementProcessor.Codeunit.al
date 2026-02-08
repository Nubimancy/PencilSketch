namespace Nubimancy.PatronAuction.Auction;

using Nubimancy.PatronAuction.Provenance;

codeunit 57021 AuctionSettlementProcessor
{
    /// <summary>
    /// Handles auction settlement: payment processing, component transfer,
    /// and provenance documentation atomically.
    /// </summary>

    procedure SettleLot(var AuctionLot: Record "Auction Lot")
    var
        AuctionBid: Record "Auction Bid";
        ProvenanceChainBuilder: Codeunit "Provenance Chain Builder";
        SalesHeader: Record "Sales Header";
        Contact: Record Contact;
        IntEvents: Codeunit IntegrationEvents;
        BuyerCustomerNo: Code[20];
        IsHandled: Boolean;
        LotMustBeClosedErr: Label 'Lot %1 must be in Closed status before settlement. Current status: %2.', Comment = '%1 = Lot No., %2 = Lot Status';
        LotHasNoWinningBidderErr: Label 'Lot %1 has no winning bidder. Cannot process settlement.', Comment = '%1 = Lot No.';
        LotDidNotMeetReservePriceErr: Label 'Lot %1 did not meet reserve price. High bid: %2, Reserve: %3.', Comment = '%1 = Lot No., %2 = Current High Bid, %3 = Reserve Price';
        NoWinningBidFoundErr: Label 'No winning bid found for Lot %1.', Comment = '%1 = Lot No.';
        ViewLotDetailsLbl: Label 'View Lot Details';
        ReviewBidsLbl: Label 'Review Bids';
        ErrInfo: ErrorInfo;
    begin
        IntEvents.OnBeforeProcessSettlement(AuctionLot."Auction Event No.", AuctionLot."Lot No.", IsHandled);
        if IsHandled then
            exit;

        // Validate lot is ready for settlement
        if AuctionLot."Lot Status" <> AuctionLot."Lot Status"::Closed then begin
            ErrInfo.Message := StrSubstNo(LotMustBeClosedErr,
                AuctionLot."Lot No.", AuctionLot."Lot Status");
            ErrInfo.DetailedMessage := 'The lot must be in Closed status before settlement can be processed.';
            ErrInfo.AddAction(ViewLotDetailsLbl, Codeunit::"Auction Settlement Processor", 'ShowLotCard');
            Error(ErrInfo);
        end;

        if AuctionLot."Winning Bidder No." = '' then begin
            ErrInfo.Message := StrSubstNo(LotHasNoWinningBidderErr, AuctionLot."Lot No.");
            ErrInfo.DetailedMessage := 'Settlement requires a winning bidder to be assigned to the lot.';
            ErrInfo.AddAction(ViewLotDetailsLbl, Codeunit::"Auction Settlement Processor", 'ShowLotCard');
            ErrInfo.AddAction(ReviewBidsLbl, Codeunit::"Auction Settlement Processor", 'ShowBidList');
            Error(ErrInfo);
        end;

        if AuctionLot."Current High Bid" < AuctionLot."Reserve Price" then begin
            ErrInfo.Message := StrSubstNo(LotDidNotMeetReservePriceErr,
                AuctionLot."Lot No.", AuctionLot."Current High Bid", AuctionLot."Reserve Price");
            ErrInfo.DetailedMessage := 'The highest bid is below the reserve price. The lot cannot be settled until the reserve is met or adjusted.';
            ErrInfo.AddAction(ViewLotDetailsLbl, Codeunit::"Auction Settlement Processor", 'ShowLotCard');
            ErrInfo.AddAction(ReviewBidsLbl, Codeunit::"Auction Settlement Processor", 'ShowBidList');
            Error(ErrInfo);
        end;

        // Find winning bid
        AuctionBid.SetRange("Lot No.", AuctionLot."Lot No.");
        AuctionBid.SetRange("Bid Status", AuctionBid."Bid Status"::Won);
        if not AuctionBid.FindFirst() then begin
            ErrInfo.Message := StrSubstNo(NoWinningBidFoundErr, AuctionLot."Lot No.");
            ErrInfo.DetailedMessage := 'No bid with Won status was found for this lot. Verify the bidding process completed correctly.';
            ErrInfo.AddAction(ViewLotDetailsLbl, Codeunit::"Auction Settlement Processor", 'ShowLotCard');
            ErrInfo.AddAction(ReviewBidsLbl, Codeunit::"Auction Settlement Processor", 'ShowBidList');
            Error(ErrInfo);
        end;

        // Determine buyer customer number from contact
        BuyerCustomerNo := GetCustomerFromContact(AuctionLot."Winning Bidder No.");

        // Create sales document for settlement
        CreateSettlementSalesOrder(AuctionLot, BuyerCustomerNo);

        // Transfer provenance to buyer
        ProvenanceChainBuilder.TransferProvenance(
            AuctionLot."Lot No.",
            BuyerCustomerNo,
            Today(),
            AuctionLot."Current High Bid");

        // Update lot status
        AuctionLot."Lot Status" := AuctionLot."Lot Status"::Settled;
        AuctionLot."Settlement Amount" := AuctionLot."Current High Bid";
        AuctionLot.Modify(true);

        // Update auction event totals
        UpdateAuctionEventTotals(AuctionLot."Auction Event No.");

        IntEvents.OnAfterProcessSettlement(AuctionLot."Auction Event No.", AuctionLot."Lot No.", AuctionLot."Settlement Amount", SalesHeader."No.");
    end;

    local procedure GetCustomerFromContact(ContactNo: Code[20]): Code[20]
    var
        ContactBusinessRelation: Record "Contact Business Relation";
        NoCustomerRecordLinkedErr: Label 'No customer record linked to contact %1. Create a customer record before settlement.', Comment = '%1 = Contact No.';
        ViewCustomerLbl: Label 'View Customer';
        ErrInfo: ErrorInfo;
    begin
        ContactBusinessRelation.SetRange("Contact No.", ContactNo);
        ContactBusinessRelation.SetRange("Link to Table", ContactBusinessRelation."Link to Table"::Customer);
        if ContactBusinessRelation.FindFirst() then
            exit(ContactBusinessRelation."No.");

        ErrInfo.Message := StrSubstNo(NoCustomerRecordLinkedErr, ContactNo);
        ErrInfo.DetailedMessage := 'The winning bidder contact must be linked to a customer record before settlement can proceed.';
        ErrInfo.AddAction(ViewCustomerLbl, Codeunit::"Auction Settlement Processor", 'ShowCustomerCard');
        Error(ErrInfo);
    end;

    local procedure CreateSettlementSalesOrder(AuctionLot: Record "Auction Lot"; CustomerNo: Code[20])
    var
        SalesHeader: Record "Sales Header";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCreateSalesDocument(AuctionLot."Lot No.", AuctionLot."Winning Bidder No.", IsHandled);
        if IsHandled then
            exit;

        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", CustomerNo);
        SalesHeader."Auction Lot No." := AuctionLot."Lot No.";
        SalesHeader."Auction Event No." := AuctionLot."Auction Event No.";
        SalesHeader."Provenance Documented" := true;
        SalesHeader."Settlement Reference" := StrSubstNo('SETTLE-%1', AuctionLot."Lot No.");
        SalesHeader.Modify(true);

        IntEvents.OnAfterCreateSalesDocument(AuctionLot."Lot No.", SalesHeader);
    end;

    local procedure UpdateAuctionEventTotals(AuctionEventNo: Code[20])
    var
        AuctionEvent: Record "Auction Event";
        AuctionLot: Record "Auction Lot";
        TotalRevenue: Decimal;
    begin
        if not AuctionEvent.Get(AuctionEventNo) then
            exit;

        AuctionLot.SetRange("Auction Event No.", AuctionEventNo);
        AuctionLot.SetRange("Lot Status", AuctionLot."Lot Status"::Settled);
        if AuctionLot.FindSet() then
            repeat
                TotalRevenue += AuctionLot."Settlement Amount";
            until AuctionLot.Next() = 0;

        AuctionEvent."Total Revenue" := TotalRevenue;
        AuctionEvent.Modify(true);
    end;
}
