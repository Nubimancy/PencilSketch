namespace Nubimancy.FighterProgression.SkillTranslation;

using Nubimancy.CoreFoundation.Cultural;
using Nubimancy.FighterProgression.FighterProfile;

table 54001 SkillAssessment
{
    Caption = 'Skill Assessment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this skill assessment.';
        }
        field(2; FighterResourceNo.; Code[20])
        {
            Caption = 'Fighter Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the fighter.';
        }
        field(3; SkillCode; Code[20])
        {
            Caption = 'Skill Code';
            ToolTip = 'Specifies the standardized skill taxonomy code.';
        }
        field(4; SkillName; Text[100])
        {
            Caption = 'Skill Name';
            ToolTip = 'Specifies the name of the combat skill.';
        }
        field(5; SkillCategory; Enum SkillCategory)
        {
            Caption = 'Skill Category';
            ToolTip = 'Specifies the category of the skill (Offensive, Defensive, Mobility, Tactical).';
        }
        field(10; SkillLevel; Enum SkillLevel)
        {
            Caption = 'Skill Level';
            ToolTip = 'Specifies the current assessed level of this skill.';
        }
        field(11; MatchesUsingSkill; Integer)
        {
            Caption = 'Matches Using Skill';
            ToolTip = 'Specifies the number of matches where this skill was used.';
            MinValue = 0;
        }
        field(12; AssessmentDate; Date)
        {
            Caption = 'Assessment Date';
            ToolTip = 'Specifies the date this skill was last assessed.';
        }
        field(20; CulturalTradition; Code[20])
        {
            Caption = 'Cultural Tradition';
            TableRelation = CulturalTradition;
            ToolTip = 'Specifies the cultural fighting tradition this skill belongs to (e.g., Dwarven, Elven, Nomadic).';
        }
        field(21; CulturalStyleClassification; Text[100])
        {
            Caption = 'Cultural Style Classification';
            ToolTip = 'Specifies the cultural style classification for heritage preservation.';
        }
        field(30; ArenaStrength; Boolean)
        {
            Caption = 'Arena Strength';
            ToolTip = 'Specifies whether this skill is a strength for the current arena environment.';
        }
        field(31; ArenaWeakness; Boolean)
        {
            Caption = 'Arena Weakness';
            ToolTip = 'Specifies whether this skill is a weakness for the current arena environment.';
        }
        field(40; TrainingRecommendation; Text[250])
        {
            Caption = 'Training Recommendation';
            ToolTip = 'Specifies the recommended training path for this skill.';
        }
        field(41; GapAnalysisNotes; Text[250])
        {
            Caption = 'Gap Analysis Notes';
            ToolTip = 'Specifies notes from skill gap analysis for new arena environments.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(FighterSkill; "Fighter Resource No.", "Skill Code")
        {
        }
        key(SkillLevel; "Skill Level")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Skill Code", "Skill Name", "Skill Level")
        {
        }
    }
}
