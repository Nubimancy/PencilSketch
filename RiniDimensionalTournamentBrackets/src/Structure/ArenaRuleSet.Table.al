namespace Nubimancy.Tournament.Structure;

using Nubimancy.Tournament.Arena;

table 53011 ArenaRuleSet
{
    Caption = 'Arena Rule Set';
    DataClassification = CustomerContent;
    LookupPageId = "Arena Rule Set Setup";
    DrillDownPageId = "Arena Rule Set Setup";

    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the rule set.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; ArenaType; Enum ArenaType)
        {
            Caption = 'Arena Type';
            ToolTip = 'Specifies which arena type this rule applies to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; ArenaProfileCode; Code[20])
        {
            Caption = 'Arena Profile Code';
            ToolTip = 'Specifies the specific arena this rule applies to. Blank means all arenas of the type.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = ArenaProfile.Code;
        }
        field(4; RuleCode; Code[20])
        {
            Caption = 'Rule Code';
            ToolTip = 'Specifies the unique code for this rule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; RuleDescription; Text[250])
        {
            Caption = 'Rule Description';
            ToolTip = 'Specifies a detailed description of the rule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; RuleCategory; Option)
        {
            Caption = 'Rule Category';
            ToolTip = 'Specifies the category of the rule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Technique Restriction","Weight Class Modifier","Scoring Modifier","Environmental","Cultural","Timing";
            OptionCaption = ' ,Technique Restriction,Weight Class Modifier,Scoring Modifier,Environmental,Cultural,Timing';
        }
        field(11; ModifierValue; Decimal)
        {
            Caption = 'Modifier Value';
            ToolTip = 'Specifies the numeric modifier value for this rule (e.g., +10% weight class adjustment).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(12; RestrictedTechnique; Text[100])
        {
            Caption = 'Restricted Technique';
            ToolTip = 'Specifies the technique that is restricted by this rule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; EnforcementLevel; Option)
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
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(ArenaTypeKey; ArenaType, RuleCategory)
        {
        }
        key(ArenaProfileKey; ArenaProfileCode, RuleCategory)
        {
        }
    }
}
