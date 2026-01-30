namespace Nubimancy.TavernNetwork.AleboundCourier;

page 63043 "Courier Perf. Subpage"
{
    ApplicationArea = All;
    Caption = 'Courier Performance History';
    PageType = ListPart;
    SourceTable = "Courier Performance Record";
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
                    ToolTip = 'Specifies the start date of the period.';
                }
                field("Period End Date"; Rec."Period End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date of the period.';
                }
                field("On-Time Delivery Pct."; Rec."On-Time Delivery Pct.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the on-time delivery percentage.';
                }
                field("Quality Verification Pct."; Rec."Quality Verification Pct.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality verification compliance rate.';
                }
                field("Customer Feedback Score"; Rec."Customer Feedback Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer feedback score.';
                }
                field("Deliveries Completed"; Rec."Deliveries Completed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total deliveries completed.';
                }
                field("Total Compensation"; Rec."Total Compensation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total compensation for the period.';
                }
                field("Shared Route Deliveries"; Rec."Shared Route Deliveries")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies deliveries on shared routes.';
                }
            }
        }
    }
}
