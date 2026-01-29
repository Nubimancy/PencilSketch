namespace Nubimancy.SportsBroadcasting.Narrative;

using Nubimancy.SportsBroadcasting.Enums;
using Nubimancy.Exhibition.Event;

table 55005 "Season Narrative"
{
    Caption = 'Season Narrative';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this season narrative.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Narrative Title"; Text[100])
        {
            Caption = 'Narrative Title';
            ToolTip = 'Specifies the title of the storyline or narrative.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Narrative Type"; Enum "Narrative Type")
        {
            Caption = 'Narrative Type';
            ToolTip = 'Specifies the type of narrative (rivalry, championship race, underdog story, etc.).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; Description; Text[2048])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the full narrative description and storyline context.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Fighter 1 Contact No."; Code[20])
        {
            Caption = 'Fighter 1 Contact No.';
            ToolTip = 'Specifies the primary fighter in this narrative.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(11; "Fighter 1 Name"; Text[100])
        {
            Caption = 'Fighter 1 Name';
            ToolTip = 'Specifies the name of the primary fighter.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Fighter 2 Contact No."; Code[20])
        {
            Caption = 'Fighter 2 Contact No.';
            ToolTip = 'Specifies the secondary fighter in this narrative (for rivalries).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(13; "Fighter 2 Name"; Text[100])
        {
            Caption = 'Fighter 2 Name';
            ToolTip = 'Specifies the name of the secondary fighter.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event associated with this narrative.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(21; "Season Code"; Code[20])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season this narrative belongs to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; "Match Count"; Integer)
        {
            Caption = 'Match Count';
            ToolTip = 'Specifies the total number of matches between the fighters in this rivalry.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(31; "Fighter 1 Wins"; Integer)
        {
            Caption = 'Fighter 1 Wins';
            ToolTip = 'Specifies the win count for fighter 1 in this rivalry.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(32; "Fighter 2 Wins"; Integer)
        {
            Caption = 'Fighter 2 Wins';
            ToolTip = 'Specifies the win count for fighter 2 in this rivalry.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(33; "Avg Score Differential"; Decimal)
        {
            Caption = 'Avg Score Differential';
            ToolTip = 'Specifies the average score difference in matches (lower = closer rivalry).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(40; "Fan Engagement Pct"; Decimal)
        {
            Caption = 'Fan Engagement %';
            ToolTip = 'Specifies the fan engagement percentage relative to baseline (100% = baseline).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(41; "Storyline Tags"; Text[250])
        {
            Caption = 'Storyline Tags';
            ToolTip = 'Specifies tags for this narrative (e.g., Fire/Ice Rivalry, Peak Championship).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(50; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether this narrative is currently active and developing.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(51; "Created Date"; Date)
        {
            Caption = 'Created Date';
            ToolTip = 'Specifies the date this narrative was created.';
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
        key(TypeKey; "Narrative Type", Active)
        {
        }
        key(FighterKey; "Fighter 1 Contact No.", "Fighter 2 Contact No.")
        {
        }
        key(SeasonKey; "Season Code", Active)
        {
        }
        key(EngagementKey; "Fan Engagement Pct")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Narrative Title", "Narrative Type")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today();
    end;
}
