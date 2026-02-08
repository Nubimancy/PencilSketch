namespace Nubimancy.SportsBroadcasting.Narrative;

page 55033 "Fan Engagement Analytics"
{
    Caption = 'Fan Engagement Analytics';
    PageType = List;
    AboutTitle = 'Analyze Fan Attendance and Engagement';
    AboutText = 'Track attendance counts, engagement percentages, trending scores, and Peak championship metrics to measure fan interest and optimize promotional strategies across arenas.';
    SourceTable = "Fan Engagement Metric";
    ApplicationArea = All;
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            repeater(MetricsGroup)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Metric Type"; Rec."Metric Type")
                {
                    ApplicationArea = All;
                }
                field("Measurement Date"; Rec."Measurement Date")
                {
                    ApplicationArea = All;
                }
                field("Arena Code"; Rec."Arena Code")
                {
                    ApplicationArea = All;
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                }
                field("Fighter Code"; Rec."Fighter Code")
                {
                    ApplicationArea = All;
                }
                field("Attendance Count"; Rec."Attendance Count")
                {
                    ApplicationArea = All;
                }
                field("Engagement Percentage"; Rec."Engagement Percentage")
                {
                    ApplicationArea = All;
                }
                field("Trending Score"; Rec."Trending Score")
                {
                    ApplicationArea = All;
                }
                field("Is Peak"; Rec."Is Peak")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ViewTrends)
            {
                ApplicationArea = All;
                Caption = 'View Trending Metrics';
                ToolTip = 'Filter to show only trending engagement metrics.';
                Image = Trend;

                trigger OnAction()
                begin
                    Rec.SetFilter("Trending Score", '>150');
                    CurrPage.Update(false);
                end;
            }
            action(ClearFilters)
            {
                ApplicationArea = All;
                Caption = 'Clear Filters';
                ToolTip = 'Clear all filters and show all metrics.';
                Image = ClearFilter;

                trigger OnAction()
                begin
                    Rec.Reset();
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
