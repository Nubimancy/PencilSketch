namespace Nubimancy.PatronAuction.Auction;

page 57020 "Auction Planning Workspace"
{
    Caption = 'Auction Planning Workspace';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Tasks;
    SourceTable = "Auction Event";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the auction event number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the auction event.';
                }
                field("Auction Date"; Rec."Auction Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scheduled auction date.';
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start time.';
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end time.';
                }
                field("Auction Status"; Rec."Auction Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status.';
                }
                field(Location; Rec.Location)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the auction location.';
                }
            }
            group(Settings)
            {
                Caption = 'Settings';

                field("Auctioneer Code"; Rec."Auctioneer Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the auctioneer.';
                }
                field("Default Bid Increment"; Rec."Default Bid Increment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default bid increment.';
                }
                field("Auction Rules"; Rec."Auction Rules")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the auction rules.';
                }
            }
            group(Summary)
            {
                Caption = 'Summary';

                field("Total Lots"; Rec."Total Lots")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of lots.';
                }
                field("Total Revenue"; Rec."Total Revenue")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total revenue generated.';
                }
            }
        }
    }
}
