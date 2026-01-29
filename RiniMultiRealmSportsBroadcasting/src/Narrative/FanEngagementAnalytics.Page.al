namespace Nubimancy.SportsBroadcasting.Narrative;

page 55033 "Fan Engagement Analytics"
{
    Caption = 'Fan Engagement Analytics';
    PageType = List;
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
                    ToolTip = 'Specifies the unique identifier for this engagement metric.';
                }
                field("Metric Type"; Rec."Metric Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of engagement metric.';
                }
                field("Measurement Date"; Rec."Measurement Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date this metric was measured.';
                }
                field("Arena Code"; Rec."Arena Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena for this metric.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event this metric relates to.';
                }
                field("Fighter Code"; Rec."Fighter Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter this metric relates to.';
                }
                field("Attendance Count"; Rec."Attendance Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attendance count.';
                }
                field("Engagement Percentage"; Rec."Engagement Percentage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the engagement as percentage of baseline.';
                }
                field("Trending Score"; Rec."Trending Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the calculated trending score.';
                }
                field("Is Peak"; Rec."Is Peak")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this represents a peak engagement period.';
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
