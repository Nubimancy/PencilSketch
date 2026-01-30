namespace Nubimancy.Tournament.Structure;

using Nubimancy.Tournament.Arena;

table 53011 "Arena Rule Set"
{
    Caption = 'Arena Rule Set';
    DataClassification = CustomerContent;
    LookupPageId = "Arena Rule Set Setup";
    DrillDownPageId = "Arena Rule Set Setup";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the rule set.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Arena Type"; Enum "Arena Type")
        {
            Caption = 'Arena Type';
            ToolTip = 'Specifies which arena type this rule applies to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Arena Profile Code"; Code[20])
        {
            Caption = 'Arena Profile Code';
            ToolTip = 'Specifies the specific arena this rule applies to. Blank means all arenas of the type.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Arena Profile".Code;
        }
        field(4; "Rule Code"; Code[20])
        {
            Caption = 'Rule Code';
            ToolTip = 'Specifies the unique code for this rule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; "Rule Description"; Text[250])
        {
            Caption = 'Rule Description';
            ToolTip = 'Specifies a detailed description of the rule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Rule Category"; Option)
        {
            Caption = 'Rule Category';
            ToolTip = 'Specifies the category of the rule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Technique Restriction","Weight Class Modifier","Scoring Modifier","Environmental","Cultural","Timing";
            OptionCaption = ' ,Technique Restriction,Weight Class Modifier,Scoring Modifier,Environmental,Cultural,Timing';
        }
        field(11; "Modifier Value"; Decimal)
        {
            Caption = 'Modifier Value';
            ToolTip = 'Specifies the numeric modifier value for this rule (e.g., +10% weight class adjustment).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(12; "Restricted Technique"; Text[100])
        {
            Caption = 'Restricted Technique';
            ToolTip = 'Specifies the technique that is restricted by this rule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; "Enforcement Level"; Option)
        {
            Caption = 'Enforcement Level';
            ToolTip = 'Specifies how strictly this rule is enforced.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ",Advisory,Mandatory,Disqualifying;
            OptionCaption = ' ,Advisory,Mandatory,Disqualifying';
        }
        field(20; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether this rule is currently active.';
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
        key(ArenaTypeKey; "Arena Type", "Rule Category")
        {
        }
        key(ArenaProfileKey; "Arena Profile Code", "Rule Category")
        {
        }
    }
}
