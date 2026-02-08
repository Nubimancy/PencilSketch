namespace Nubimancy.PatronAuction.Auction;

using Nubimancy.PatronAuction.Provenance;

table 57021 AuctionLot
{
    Caption = 'Auction Lot';
    DataClassification = CustomerContent;

    fields
    {
        field(1; LotNo.; Code[20])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the unique lot number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; AuctionEventNo.; Code[20])
        {
            Caption = 'Auction Event No.';
            ToolTip = 'Specifies the auction event this lot belongs to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Auction Event"."No.";
        }
        field(3; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the auction lot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species of the component in this lot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; ComponentType; Text[50])
        {
            Caption = 'Component Type';
            ToolTip = 'Specifies the type of component in this lot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; Quantity; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity of components in this lot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(7; ReservePrice; Decimal)
        {
            Caption = 'Reserve Price';
            ToolTip = 'Specifies the minimum acceptable price for this lot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(8; OpeningBid; Decimal)
        {
            Caption = 'Opening Bid';
            ToolTip = 'Specifies the starting bid amount.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(9; CurrentHighBid; Decimal)
        {
            Caption = 'Current High Bid';
            ToolTip = 'Specifies the current highest bid amount.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; WinningBidderNo.; Code[20])
        {
            Caption = 'Winning Bidder No.';
            ToolTip = 'Specifies the contact number of the winning bidder.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(11; BidIncrement; Decimal)
        {
            Caption = 'Bid Increment';
            ToolTip = 'Specifies the minimum bid increment for this lot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(12; LotStatus; Enum "Auction Status")
        {
            Caption = 'Lot Status';
            ToolTip = 'Specifies the current status of this lot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; ProvenanceStatus; Enum "Provenance Status")
        {
            Caption = 'Provenance Status';
            ToolTip = 'Specifies the provenance documentation status.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(14; SustainabilityCertification; Text[100])
        {
            Caption = 'Sustainability Certification';
            ToolTip = 'Specifies the sustainability certification reference.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(15; SettlementAmount; Decimal)
        {
            Caption = 'Settlement Amount';
            ToolTip = 'Specifies the final settlement amount for the lot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Lot No.")
        {
            Clustered = true;
        }
        key(AuctionKey; "Auction Event No.")
        {
            SumIndexFields = "Quantity", "Reserve Price", "Opening Bid", "Current High Bid", "Settlement Amount";
        }
    }
}
