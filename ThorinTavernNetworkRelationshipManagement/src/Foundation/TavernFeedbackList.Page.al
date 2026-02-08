namespace Nubimancy.TavernNetwork.Foundation;

page 63004 "Tavern Feedback List"
{
    Caption = 'Tavern Feedback';
    PageType = List;
    AboutTitle = 'About Tavern Feedback';
    AboutText = 'View tavern feedback with quality ratings, delivery ratings, selection ratings, comments, and issue resolution status for tavern network relationship management.';
    SourceTable = "Tavern Feedback";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Tavern Feedback Card";

    layout
    {
        area(Content)
        {
            repeater(Feedback)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number.';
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
                field("Comments"; Rec."Comments")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional comments.';
                }
                field("Issue Resolved"; Rec."Issue Resolved")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if any issue has been resolved.';
                }
            }
        }
    }
}
