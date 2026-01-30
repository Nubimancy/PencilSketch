namespace Nubimancy.Tournament.Match;

using Nubimancy.Tournament.Arena;

table 53022 "Environmental Condition Log"
{
    Caption = 'Environmental Condition Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the condition log.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Arena Profile Code"; Code[20])
        {
            Caption = 'Arena Profile Code';
            ToolTip = 'Specifies the arena where conditions were recorded.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Arena Profile".Code;
        }
        field(3; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event associated with this condition log.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "Match Record Entry No."; Integer)
        {
            Caption = 'Match Record Entry No.';
            ToolTip = 'Specifies the match record this condition was logged for.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Match Record"."Entry No.";
        }
        field(10; "Log DateTime"; DateTime)
        {
            Caption = 'Log DateTime';
            ToolTip = 'Specifies the date and time the condition was recorded.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; Severity; Enum "Environmental Severity")
        {
            Caption = 'Severity';
            ToolTip = 'Specifies the environmental severity at the time of logging.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Risk Percentage"; Decimal)
        {
            Caption = 'Risk Percentage';
            ToolTip = 'Specifies the environmental risk percentage (0-100).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(20; "Condition Type"; Text[50])
        {
            Caption = 'Condition Type';
            ToolTip = 'Specifies the type of environmental condition (e.g., Lava Flow, Sandstorm, Tidal Surge).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Condition Description"; Text[250])
        {
            Caption = 'Condition Description';
            ToolTip = 'Specifies a detailed description of the environmental condition.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; "Safety Hold Active"; Boolean)
        {
            Caption = 'Safety Hold Active';
            ToolTip = 'Specifies whether a safety hold is active due to this condition.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Safety Hold Cleared By"; Text[100])
        {
            Caption = 'Safety Hold Cleared By';
            ToolTip = 'Specifies who cleared the safety hold.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(32; "Safety Hold Cleared DateTime"; DateTime)
        {
            Caption = 'Safety Hold Cleared DateTime';
            ToolTip = 'Specifies when the safety hold was cleared.';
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
        key(ArenaKey; "Arena Profile Code", "Log DateTime")
        {
        }
        key(EventKey; "Event No.", "Log DateTime")
        {
        }
        key(MatchKey; "Match Record Entry No.")
        {
        }
    }
}
