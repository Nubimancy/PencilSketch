namespace Nubimancy.PatronAuction.Auction;

using Nubimancy.PatronAuction.Provenance;

page 57030 "Auction Execution Console"
{
    Caption = 'Auction Execution Console';
    PageType = Card;
    AboutTitle = 'About Auction Execution';
    AboutText = 'Execute live auction events including opening and closing bidding, managing auction lots, and processing settlements. Tracks auction status, lot details, and total revenue generated from sustainably sourced creature components.';
    ApplicationArea = All;
    UsageCategory = Tasks;
    SourceTable = "Auction Event";

    layout
    {
        area(Content)
        {
            group(AuctionHeader)
            {
                Caption = 'Auction Event';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the auction event number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the auction description.';
                }
                field("Auction Status"; Rec."Auction Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the auction status.';
                }
                field("Auction Date"; Rec."Auction Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the auction date.';
                }
                field("Total Revenue"; Rec."Total Revenue")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total revenue.';
                }
            }
            part(AuctionLots; "Auction Lot List")
            {
                Caption = 'Auction Lots';
                ApplicationArea = All;
                SubPageLink = "Auction Event No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenAuction)
            {
                Caption = 'Open Auction';
                ToolTip = 'Opens the auction for bidding.';
                ApplicationArea = All;
                Image = Open;

                trigger OnAction()
                begin
                    Rec."Auction Status" := Rec."Auction Status"::Active;
                    Rec.Modify(true);
                end;
            }
            action(CloseAuction)
            {
                Caption = 'Close Auction';
                ToolTip = 'Closes the auction for bidding.';
                ApplicationArea = All;
                Image = Close;

                trigger OnAction()
                begin
                    Rec."Auction Status" := Rec."Auction Status"::Closed;
                    Rec.Modify(true);
                end;
            }
            action(SettleAll)
            {
                Caption = 'Settle All Lots';
                ToolTip = 'Processes settlement for all closed lots.';
                ApplicationArea = All;
                Image = PostDocument;

                trigger OnAction()
                var
                    AuctionLot: Record "Auction Lot";
                    SettlementProcessor: Codeunit "Auction Settlement Processor";
                    AllClosedLotsSettledMsg: Label 'All closed lots have been settled.';
                begin
                    AuctionLot.SetRange("Auction Event No.", Rec."No.");
                    AuctionLot.SetRange("Lot Status", AuctionLot."Lot Status"::Closed);
                    if AuctionLot.FindSet() then
                        repeat
                            SettlementProcessor.SettleLot(AuctionLot);
                        until AuctionLot.Next() = 0;

                    Message(AllClosedLotsSettledMsg);
                end;
            }
        }
    }
}
