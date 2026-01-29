namespace Nubimancy.SportsBroadcasting.Narrative;

using Nubimancy.SportsBroadcasting.Enums;

page 55204 "Fan Engagement Analytics"
{
    Caption = 'Fan Engagement Analytics';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Fan Engagement Metric";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Metrics)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event this engagement metric relates to.';
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena city for this engagement measurement.';
                }
                field("Engagement Source"; Rec."Engagement Source")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source of audience engagement.';
                }
                field("Measurement Date"; Rec."Measurement Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date this engagement was measured.';
                }
                field("Baseline Attendance"; Rec."Baseline Attendance")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the baseline attendance figure.';
                }
                field("Actual Attendance"; Rec."Actual Attendance")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual attendance recorded.';
                }
                field("Engagement Pct of Baseline"; Rec."Engagement Pct of Baseline")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the engagement as a percentage of baseline.';
                }
                field("Broadcast Reach"; Rec."Broadcast Reach")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of people reached via broadcast.';
                }
                field("Tavern Attendance"; Rec."Tavern Attendance")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attendance at tavern watch parties.';
                }
                field("Is Trending"; Rec."Is Trending")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this metric is flagged as trending.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
}
