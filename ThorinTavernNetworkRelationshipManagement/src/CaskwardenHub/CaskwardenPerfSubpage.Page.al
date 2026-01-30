namespace Nubimancy.TavernNetwork.CaskwardenHub;

page 63032 "Caskwarden Perf. Subpage"
{
    ApplicationArea = All;
    Caption = 'Performance History';
    PageType = ListPart;
    SourceTable = "Caskwarden Performance Record";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Period Start Date"; Rec."Period Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date of the performance period.';
                }
                field("Period End Date"; Rec."Period End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date of the performance period.';
                }
                field("Overall Score"; Rec."Overall Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overall performance score.';
                }
                field(Rating; Rec.Rating)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the performance rating.';
                }
                field("Delivery Quality Pct."; Rec."Delivery Quality Pct.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery quality percentage.';
                }
                field("On-Time Delivery Pct."; Rec."On-Time Delivery Pct.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the on-time delivery percentage.';
                }
                field("Quality Incidents"; Rec."Quality Incidents")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of quality incidents.';
                }
            }
        }
    }
}
