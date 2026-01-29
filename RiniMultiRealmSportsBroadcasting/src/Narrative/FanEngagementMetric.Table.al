namespace Nubimancy.SportsBroadcasting.Narrative;

using Nubimancy.Core.Geography;

table 55031 "Fan Engagement Metric"
{
    Caption = 'Fan Engagement Metric';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique identifier for this engagement metric.';
            ApplicationArea = All;
            AutoIncrement = true;
        }
        field(10; "Metric Type"; Enum "Engagement Metric Type")
        {
            Caption = 'Metric Type';
            ToolTip = 'Specifies the type of engagement metric.';
            ApplicationArea = All;
        }
        field(11; "Measurement Date"; Date)
        {
            Caption = 'Measurement Date';
            ToolTip = 'Specifies the date this metric was measured.';
            ApplicationArea = All;
        }
        field(20; "Arena Code"; Code[20])
        {
            Caption = 'Arena Code';
            ToolTip = 'Specifies the arena for this metric.';
            ApplicationArea = All;
            TableRelation = City."City Code";
        }
        field(21; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event this metric relates to.';
            ApplicationArea = All;
        }
        field(22; "Fighter Code"; Code[20])
        {
            Caption = 'Fighter Code';
            ToolTip = 'Specifies the fighter this metric relates to.';
            ApplicationArea = All;
        }
        field(23; "Narrative Code"; Code[20])
        {
            Caption = 'Narrative Code';
            ToolTip = 'Specifies the narrative this metric relates to.';
            ApplicationArea = All;
            TableRelation = "Season Narrative"."Narrative Code";
        }
        field(30; "Attendance Count"; Integer)
        {
            Caption = 'Attendance Count';
            ToolTip = 'Specifies the attendance count.';
            ApplicationArea = All;
        }
        field(31; "Baseline Attendance"; Integer)
        {
            Caption = 'Baseline Attendance';
            ToolTip = 'Specifies the baseline attendance for comparison.';
            ApplicationArea = All;
        }
        field(32; "Engagement Percentage"; Decimal)
        {
            Caption = 'Engagement Percentage';
            ToolTip = 'Specifies the engagement as percentage of baseline.';
            ApplicationArea = All;
        }
        field(40; "Broadcast Views"; Integer)
        {
            Caption = 'Broadcast Views';
            ToolTip = 'Specifies the number of broadcast views.';
            ApplicationArea = All;
        }
        field(41; "Social Mentions"; Integer)
        {
            Caption = 'Social Mentions';
            ToolTip = 'Specifies the number of social/tavern mentions.';
            ApplicationArea = All;
        }
        field(42; "Merchandise Sales"; Decimal)
        {
            Caption = 'Merchandise Sales';
            ToolTip = 'Specifies merchandise sales related to this metric.';
            ApplicationArea = All;
        }
        field(50; "Trending Score"; Decimal)
        {
            Caption = 'Trending Score';
            ToolTip = 'Specifies the calculated trending score.';
            ApplicationArea = All;
            Editable = false;
        }
        field(51; "Is Peak"; Boolean)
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
        }
        key(NarrativeKey; "Narrative Code", "Measurement Date")
        {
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
