namespace Nubimancy.PatronAuction.Auction;

using Nubimancy.PatronAuction.Provenance;

codeunit 57021 "Auction Settlement Processor"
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
        BuyerCustomerNo: Code[20];
        LotMustBeClosedErr: Label 'Lot %1 must be in Closed status before settlement. Current status: %2.', Comment = '%1 = Lot No., %2 = Lot Status';
        LotHasNoWinningBidderErr: Label 'Lot %1 has no winning bidder. Cannot process settlement.', Comment = '%1 = Lot No.';
        LotDidNotMeetReservePriceErr: Label 'Lot %1 did not meet reserve price. High bid: %2, Reserve: %3.', Comment = '%1 = Lot No., %2 = Current High Bid, %3 = Reserve Price';
        NoWinningBidFoundErr: Label 'No winning bid found for Lot %1.', Comment = '%1 = Lot No.';
    begin
        // Validate lot is ready for settlement
        if AuctionLot."Lot Status" <> AuctionLot."Lot Status"::Closed then
            Error(LotMustBeClosedErr,
                AuctionLot."Lot No.", AuctionLot."Lot Status");

        if AuctionLot."Winning Bidder No." = '' then
            Error(LotHasNoWinningBidderErr, AuctionLot."Lot No.");

        if AuctionLot."Current High Bid" < AuctionLot."Reserve Price" then
            Error(LotDidNotMeetReservePriceErr,
                AuctionLot."Lot No.", AuctionLot."Current High Bid", AuctionLot."Reserve Price");

        // Find winning bid
        AuctionBid.SetRange("Lot No.", AuctionLot."Lot No.");
        AuctionBid.SetRange("Bid Status", AuctionBid."Bid Status"::Won);
        if not AuctionBid.FindFirst() then
            Error(NoWinningBidFoundErr, AuctionLot."Lot No.");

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
    end;

    local procedure GetCustomerFromContact(ContactNo: Code[20]): Code[20]
    var
        ContactBusinessRelation: Record "Contact Business Relation";
        NoCustomerRecordLinkedErr: Label 'No customer record linked to contact %1. Create a customer record before settlement.', Comment = '%1 = Contact No.';
    begin
        ContactBusinessRelation.SetRange("Contact No.", ContactNo);
        ContactBusinessRelation.SetRange("Link to Table", ContactBusinessRelation."Link to Table"::Customer);
        if ContactBusinessRelation.FindFirst() then
            exit(ContactBusinessRelation."No.");

        Error(NoCustomerRecordLinkedErr, ContactNo);
    end;

    local procedure CreateSettlementSalesOrder(AuctionLot: Record "Auction Lot"; CustomerNo: Code[20])
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", CustomerNo);
        SalesHeader."Auction Lot No." := AuctionLot."Lot No.";
        SalesHeader."Auction Event No." := AuctionLot."Auction Event No.";
        SalesHeader."Provenance Documented" := true;
        SalesHeader."Settlement Reference" := StrSubstNo('SETTLE-%1', AuctionLot."Lot No.");
        SalesHeader.Modify(true);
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
