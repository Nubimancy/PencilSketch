namespace Nubimancy.MultiHabitat.Education;

table 58003 "Educational Program Template"
{
    Caption = 'Educational Program Template';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the unique code for this program template.';
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the name of the educational program.';
        }
        field(3; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the educational program.';
        }
        field(10; "Curriculum Focus"; Text[100])
        {
            Caption = 'Curriculum Focus';
            ToolTip = 'Specifies the primary curriculum focus area.';
        }
        field(11; "Min. Age"; Integer)
        {
            Caption = 'Min. Age';
            MinValue = 0;
            ToolTip = 'Specifies the minimum participant age for this program.';
        }
        field(12; "Max. Age"; Integer)
        {
            Caption = 'Max. Age';
            MinValue = 0;
            ToolTip = 'Specifies the maximum participant age for this program.';
        }
        field(13; "Age Group Tag"; Text[50])
        {
            Caption = 'Age Group Tag';
            ToolTip = 'Specifies the age-appropriate content tag for this program.';
        }
        field(20; "Duration (Hours)"; Decimal)
        {
            Caption = 'Duration (Hours)';
            DecimalPlaces = 1;
            MinValue = 0;
            ToolTip = 'Specifies the program duration in hours.';
        }
        field(21; "Max. Participants"; Integer)
        {
            Caption = 'Max. Participants';
            MinValue = 0;
            ToolTip = 'Specifies the maximum number of participants per session.';
        }
        field(30; "Habitat Code"; Code[20])
        {
            Caption = 'Habitat Code';
            TableRelation = "Habitat Profile".Code;
            ToolTip = 'Specifies the habitat used for this program.';
        }
        field(31; "Requires Creature Interaction"; Boolean)
        {
            Caption = 'Requires Creature Interaction';
            ToolTip = 'Specifies whether this program requires creature interaction.';
        }
        field(40; "Safety Protocol"; Text[250])
        {
            Caption = 'Safety Protocol';
            ToolTip = 'Specifies the visitor safety protocol for this program.';
        }
        field(50; "Pre-Assessment Required"; Boolean)
        {
            Caption = 'Pre-Assessment Required';
            ToolTip = 'Specifies whether a pre-session assessment is required.';
        }
        field(51; "Post-Assessment Required"; Boolean)
        {
            Caption = 'Post-Assessment Required';
            ToolTip = 'Specifies whether a post-session assessment is required.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(HabitatKey; "Habitat Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Name, "Curriculum Focus")
        {
        }
    }
}
