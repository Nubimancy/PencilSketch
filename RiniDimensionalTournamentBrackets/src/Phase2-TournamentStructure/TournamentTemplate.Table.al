namespace Nubimancy.Tournament.Structure;

using Nubimancy.Tournament.Arena;

table 53010 "Tournament Template"
{
    Caption = 'Tournament Template';
    DataClassification = CustomerContent;
    LookupPageId = "Tournament Planning Workspace";
    DrillDownPageId = "Tournament Planning Workspace";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the tournament template.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the name of the tournament template.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Arena Type"; Enum "Arena Type")
        {
            Caption = 'Arena Type';
            ToolTip = 'Specifies which arena type this template is designed for.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "Arena Profile Code"; Code[20])
        {
            Caption = 'Arena Profile Code';
            ToolTip = 'Specifies the specific arena profile for this template.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Arena Profile".Code;
        }
        field(5; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a detailed description of the tournament template.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Max Participants"; Integer)
        {
            Caption = 'Max Participants';
            ToolTip = 'Specifies the maximum number of participants for this tournament format.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 2;
        }
        field(11; "Bracket Format"; Option)
        {
            Caption = 'Bracket Format';
            ToolTip = 'Specifies the bracket format (Single Elimination, Double Elimination, Round Robin).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Single Elimination","Double Elimination","Round Robin";
            OptionCaption = ' ,Single Elimination,Double Elimination,Round Robin';
        }
        field(12; "Rounds Per Match"; Integer)
        {
            Caption = 'Rounds Per Match';
            ToolTip = 'Specifies the number of rounds per match in this tournament format.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 1;
        }
        field(13; "Match Duration (Min)"; Integer)
        {
            Caption = 'Match Duration (Min)';
            ToolTip = 'Specifies the standard match duration in minutes.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 1;
        }
        field(20; "Weight Class Restriction"; Text[100])
        {
            Caption = 'Weight Class Restriction';
            ToolTip = 'Specifies weight class restrictions for this template.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Combat Style Filter"; Text[100])
        {
            Caption = 'Combat Style Filter';
            ToolTip = 'Specifies combat style requirements or restrictions.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; "Season Code"; Code[20])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season this template belongs to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether this tournament template is active.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(ArenaTypeKey; "Arena Type")
        {
        }
        key(SeasonKey; "Season Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Name, "Arena Type", "Bracket Format")
        {
        }
    }
}
