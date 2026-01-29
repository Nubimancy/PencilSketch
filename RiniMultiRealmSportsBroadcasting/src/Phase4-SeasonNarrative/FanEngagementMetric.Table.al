namespace Nubimancy.SportsBroadcasting.Narrative;

using Nubimancy.SportsBroadcasting.Enums;
using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.Exhibition.Event;

table 55006 "Fan Engagement Metric"
{
    Caption = 'Fan Engagement Metric';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this fan engagement metric.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event this engagement metric relates to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(3; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the arena city for this engagement measurement.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(4; "Engagement Source"; Enum "Engagement Source")
        {
            Caption = 'Engagement Source';
            ToolTip = 'Specifies the source of audience engagement.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Measurement Date"; Date)
        {
            Caption = 'Measurement Date';
            ToolTip = 'Specifies the date this engagement was measured.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Narrative Entry No."; Integer)
        {
            Caption = 'Narrative Entry No.';
            ToolTip = 'Specifies the season narrative entry this engagement relates to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Season Narrative"."Entry No.";
        }
        field(20; "Baseline Attendance"; Integer)
        {
            Caption = 'Baseline Attendance';
            ToolTip = 'Specifies the baseline attendance figure for comparison.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(21; "Actual Attendance"; Integer)
        {
            Caption = 'Actual Attendance';
            ToolTip = 'Specifies the actual attendance recorded.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(22; "Engagement Pct of Baseline"; Decimal)
        {
            Caption = 'Engagement % of Baseline';
            ToolTip = 'Specifies the engagement as a percentage of baseline (>100% = above average).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; "Broadcast Reach"; Integer)
        {
            Caption = 'Broadcast Reach';
            ToolTip = 'Specifies the number of people reached via broadcast for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(31; "Tavern Attendance"; Integer)
        {
            Caption = 'Tavern Attendance';
            ToolTip = 'Specifies the attendance at tavern watch parties for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(40; "Fighter 1 Contact No."; Code[20])
        {
            Caption = 'Fighter 1 Contact No.';
            ToolTip = 'Specifies the primary fighter featured in this engagement.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(41; "Fighter 2 Contact No."; Code[20])
        {
            Caption = 'Fighter 2 Contact No.';
            ToolTip = 'Specifies the secondary fighter featured in this engagement.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(50; "Is Trending"; Boolean)
        {
            Caption = 'Is Trending';
            ToolTip = 'Specifies whether this engagement metric is flagged as trending.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(EventKey; "Event No.", "City Code", "Measurement Date")
        {
        }
        key(CityKey; "City Code", "Measurement Date")
        {
        }
        key(NarrativeKey; "Narrative Entry No.", "Measurement Date")
        {
        }
        key(TrendKey; "Is Trending", "Engagement Pct of Baseline")
        {
        }
    }
}
