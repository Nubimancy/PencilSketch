namespace Nubimancy.TavernNetwork.Foundation;

page 63005 "Tavern Feedback Card"
{
    Caption = 'Tavern Feedback';
    PageType = Card;
    AboutTitle = 'About Tavern Feedback Details';
    AboutText = 'Manage tavern feedback details including quality, delivery, and selection ratings, detailed comments, related orders and batches, and issue resolution tracking.';
    SourceTable = "Tavern Feedback";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number.';
                    Editable = false;
                }
                field("Tavern No."; Rec."Tavern No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the tavern customer number.';
                }
                field("Feedback Date"; Rec."Feedback Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the feedback was received.';
                }
                field("Feedback Type"; Rec."Feedback Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the category of feedback.';
                }
            }
            group(Ratings)
            {
                Caption = 'Ratings';

                field("Quality Rating"; Rec."Quality Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality rating (1-5).';
                }
                field("Delivery Rating"; Rec."Delivery Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery rating (1-5).';
                }
                field("Selection Rating"; Rec."Selection Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the selection rating (1-5).';
                }
            }
            group(Details)
            {
                Caption = 'Details';

                field("Comments"; Rec."Comments")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional comments.';
                    MultiLine = true;
                }
                field("Related Order No."; Rec."Related Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the related sales order number.';
                }
                field("Related Batch No."; Rec."Related Batch No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the related batch number.';
                }
            }
            group(Resolution)
            {
                Caption = 'Resolution';

                field("Issue Resolved"; Rec."Issue Resolved")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if any issue has been resolved.';
                }
                field("Resolution Date"; Rec."Resolution Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the issue was resolved.';
                }
                field("Resolution Notes"; Rec."Resolution Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies notes about the resolution.';
                    MultiLine = true;
                }
            }
        }
    }
}
