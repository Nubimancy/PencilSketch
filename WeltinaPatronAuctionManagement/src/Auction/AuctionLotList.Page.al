namespace Nubimancy.PatronAuction.Auction;

using Nubimancy.PatronAuction.Provenance;

page 57021 "Auction Lot List"
{
    Caption = 'Auction Lot List';
    PageType = List;
    AboutTitle = 'About Auction Lots';
    AboutText = 'Browse auction lots including species, component types, quantities, reserve prices, opening bids, current high bids, and provenance status. Each lot represents sustainably harvested creature components available for auction.';
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Auction Lot";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lot number.';
                }
                field("Auction Event No."; Rec."Auction Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the auction event.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lot description.';
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the species.';
                }
                field("Component Type"; Rec."Component Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the component type.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity.';
                }
                field("Reserve Price"; Rec."Reserve Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reserve price.';
                }
                field("Opening Bid"; Rec."Opening Bid")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the opening bid.';
                }
                field("Current High Bid"; Rec."Current High Bid")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current high bid.';
                }
                field("Lot Status"; Rec."Lot Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lot status.';
                }
                field("Provenance Status"; Rec."Provenance Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the provenance status.';
                }
            }
        }
    }
}
