namespace Nubimancy.TavernNetwork.TavernProfile;

page 63003 "Tavern Feedback Subpage"
{
    ApplicationArea = All;
    Caption = 'Tavern Feedback';
    PageType = ListPart;
    SourceTable = "Tavern Feedback";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Feedback Date"; Rec."Feedback Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date this feedback was received.';
                }
                field("Feedback Type"; Rec."Feedback Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the category of feedback.';
                }
                field("Satisfaction Rating"; Rec."Satisfaction Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the satisfaction rating.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the detailed feedback description.';
                }
                field("Resolution Status"; Rec."Resolution Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current resolution status.';
                }
            }
        }
    }
}
