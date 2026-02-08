namespace Nubimancy.FighterProgression.SkillTranslation;

using Nubimancy.FighterProgression.FighterProfile;

table 54002 SkillTranslationRule
{
    Caption = 'Skill Translation Rule';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this translation rule.';
        }
        field(2; SourceSkillCode; Code[20])
        {
            Caption = 'Source Skill Code';
            ToolTip = 'Specifies the source skill code being translated.';
        }
        field(3; SourceSkillName; Text[100])
        {
            Caption = 'Source Skill Name';
            ToolTip = 'Specifies the name of the source skill.';
        }
        field(4; SourceTradition; Text[100])
        {
            Caption = 'Source Tradition';
            ToolTip = 'Specifies the cultural fighting tradition of the source skill.';
        }
        field(10; TargetArenaType; Text[50])
        {
            Caption = 'Target Arena Type';
            ToolTip = 'Specifies the target arena type for the translation.';
        }
        field(11; ArenaCompatibility; Enum ArenaCompatibility)
        {
            Caption = 'Arena Compatibility';
            ToolTip = 'Specifies the compatibility level (Strong, Moderate, Weak).';
        }
        field(12; TranslationFactor; Decimal)
        {
            Caption = 'Translation Factor';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the factor by which the skill translates to the target arena (1.0 = neutral).';
        }
        field(20; TargetSkillCode; Code[20])
        {
            Caption = 'Target Skill Code';
            ToolTip = 'Specifies the equivalent skill code in the target tradition.';
        }
        field(21; TargetSkillName; Text[100])
        {
            Caption = 'Target Skill Name';
            ToolTip = 'Specifies the equivalent skill name in the target tradition.';
        }
        field(22; TargetTradition; Text[100])
        {
            Caption = 'Target Tradition';
            ToolTip = 'Specifies the cultural fighting tradition of the target skill.';
        }
        field(30; MinimumSkillLevelRequired; Enum SkillLevel)
        {
            Caption = 'Minimum Skill Level Required';
            ToolTip = 'Specifies the minimum skill level required for the translation to be effective.';
        }
        field(31; GapDescription; Text[250])
        {
            Caption = 'Gap Description';
            ToolTip = 'Specifies the training gap description when translating skills across traditions.';
        }
        field(32; TrainingRecommendation; Text[250])
        {
            Caption = 'Training Recommendation';
            ToolTip = 'Specifies training recommendations to close the skill gap.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(SourceTarget; "Source Skill Code", "Target Arena Type")
        {
        }
        key(TraditionKey; "Source Tradition", "Target Tradition")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Source Skill Name", "Target Arena Type", "Arena Compatibility")
        {
        }
    }
}
