namespace Nubimancy.SportsBroadcasting.Narrative;

using Nubimancy.Core.Geography;

table 55031 FanEngagementMetric
{
    Caption = 'Fan Engagement Metric';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique identifier for this engagement metric.';
            ApplicationArea = All;
            AutoIncrement = true;
        }
        field(10; MetricType; Enum "Engagement Metric Type")
        {
            Caption = 'Metric Type';
            ToolTip = 'Specifies the type of engagement metric.';
            ApplicationArea = All;
        }
        field(11; MeasurementDate; Date)
        {
            Caption = 'Measurement Date';
            ToolTip = 'Specifies the date this metric was measured.';
            ApplicationArea = All;
        }
        field(20; ArenaCode; Code[20])
        {
            Caption = 'Arena Code';
            ToolTip = 'Specifies the arena for this metric.';
            ApplicationArea = All;
            TableRelation = City."City Code";
        }
        field(21; EventNo.; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event this metric relates to.';
            ApplicationArea = All;
        }
        field(22; FighterCode; Code[20])
        {
            Caption = 'Fighter Code';
            ToolTip = 'Specifies the fighter this metric relates to.';
            ApplicationArea = All;
        }
        field(23; NarrativeCode; Code[20])
        {
            Caption = 'Narrative Code';
            ToolTip = 'Specifies the narrative this metric relates to.';
            ApplicationArea = All;
            TableRelation = "Season Narrative"."Narrative Code";
        }
        field(30; AttendanceCount; Integer)
        {
            Caption = 'Attendance Count';
            ToolTip = 'Specifies the attendance count.';
            ApplicationArea = All;
        }
        field(31; BaselineAttendance; Integer)
        {
            Caption = 'Baseline Attendance';
            ToolTip = 'Specifies the baseline attendance for comparison.';
            ApplicationArea = All;
        }
        field(32; EngagementPercentage; Decimal)
        {
            Caption = 'Engagement Percentage';
            ToolTip = 'Specifies the engagement as percentage of baseline.';
            ApplicationArea = All;
        }
        field(40; BroadcastViews; Integer)
        {
            Caption = 'Broadcast Views';
            ToolTip = 'Specifies the number of broadcast views.';
            ApplicationArea = All;
        }
        field(41; SocialMentions; Integer)
        {
            Caption = 'Social Mentions';
            ToolTip = 'Specifies the number of social/tavern mentions.';
            ApplicationArea = All;
        }
        field(42; MerchandiseSales; Decimal)
        {
            Caption = 'Merchandise Sales';
            ToolTip = 'Specifies merchandise sales related to this metric.';
            ApplicationArea = All;
        }
        field(50; TrendingScore; Decimal)
        {
            Caption = 'Trending Score';
            ToolTip = 'Specifies the calculated trending score.';
            ApplicationArea = All;
            Editable = false;
        }
        field(51; IsPeak; Boolean)
        {
            Caption = 'Is Peak';
            ToolTip = 'Specifies whether this represents a peak engagement period.';
            ApplicationArea = All;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(DateKey; "Measurement Date", "Arena Code")
        {
        }
        key(EventKey; "Event No.", "Measurement Date")
        {
            SumIndexFields = "Attendance Count", "Broadcast Views", "Social Mentions";
        }
        key(NarrativeKey; "Narrative Code", "Measurement Date")
        {
            SumIndexFields = "Trending Score", "Attendance Count", "Broadcast Views", "Social Mentions";
        }
        key(TrendingKey; "Trending Score")
        {
        }
    }

    trigger OnInsert()
    begin
        CalculateTrendingScore();
    end;

    trigger OnModify()
    begin
        CalculateTrendingScore();
    end;

    local procedure CalculateTrendingScore()
    begin
        // Calculate trending score based on multiple factors
        "Trending Score" := 0;

        if "Baseline Attendance" > 0 then
            "Trending Score" += ("Attendance Count" / "Baseline Attendance") * 40;

        "Trending Score" += ("Broadcast Views" / 100) * 30;
        "Trending Score" += ("Social Mentions" / 10) * 20;
        "Trending Score" += ("Merchandise Sales" / 1000) * 10;

        "Is Peak" := "Trending Score" > 150;
    end;
}
