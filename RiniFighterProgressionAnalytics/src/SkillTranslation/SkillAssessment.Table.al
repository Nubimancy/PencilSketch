namespace Nubimancy.FighterProgression.SkillTranslation;

using Nubimancy.FighterProgression.FighterProfile;

table 54001 "Skill Assessment"
{
    Caption = 'Skill Assessment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this skill assessment.';
        }
        field(2; "Fighter Resource No."; Code[20])
        {
            Caption = 'Fighter Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the fighter.';
        }
        field(3; "Skill Code"; Code[20])
        {
            Caption = 'Skill Code';
            ToolTip = 'Specifies the standardized skill taxonomy code.';
        }
        field(4; "Skill Name"; Text[100])
        {
            Caption = 'Skill Name';
            ToolTip = 'Specifies the name of the combat skill.';
        }
        field(5; "Skill Category"; Text[50])
        {
            Caption = 'Skill Category';
            ToolTip = 'Specifies the category of the skill (e.g., Offensive, Defensive, Mobility, Tactical).';
        }
        field(10; "Skill Level"; Enum "Skill Level")
        {
            Caption = 'Skill Level';
            ToolTip = 'Specifies the current assessed level of this skill.';
        }
        field(11; "Matches Using Skill"; Integer)
        {
            Caption = 'Matches Using Skill';
            ToolTip = 'Specifies the number of matches where this skill was used.';
            MinValue = 0;
        }
        field(12; "Assessment Date"; Date)
        {
            Caption = 'Assessment Date';
            ToolTip = 'Specifies the date this skill was last assessed.';
        }
        field(20; "Cultural Tradition"; Text[100])
        {
            Caption = 'Cultural Tradition';
            ToolTip = 'Specifies the cultural fighting tradition this skill belongs to (e.g., Dwarven, Elven, Nomadic).';
        }
        field(21; "Cultural Style Classification"; Text[100])
        {
            Caption = 'Cultural Style Classification';
            ToolTip = 'Specifies the cultural style classification for heritage preservation.';
        }
        field(30; "Arena Strength"; Boolean)
        {
            Caption = 'Arena Strength';
            ToolTip = 'Specifies whether this skill is a strength for the current arena environment.';
        }
        field(31; "Arena Weakness"; Boolean)
        {
            Caption = 'Arena Weakness';
            ToolTip = 'Specifies whether this skill is a weakness for the current arena environment.';
        }
        field(40; "Training Recommendation"; Text[250])
        {
            Caption = 'Training Recommendation';
            ToolTip = 'Specifies the recommended training path for this skill.';
        }
        field(41; "Gap Analysis Notes"; Text[250])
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
