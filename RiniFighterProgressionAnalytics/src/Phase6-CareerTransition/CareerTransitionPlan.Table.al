namespace Nubimancy.FighterProgression.CareerTransition;

using Nubimancy.FighterProgression.FighterProfile;

table 54006 "Career Transition Plan"
{
    Caption = 'Career Transition Plan';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this career transition plan.';
        }
        field(2; "Fighter Resource No."; Code[20])
        {
            Caption = 'Fighter Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the fighter.';
        }
        field(3; "Fighter Name"; Text[100])
        {
            Caption = 'Fighter Name';
            ToolTip = 'Specifies the name of the fighter.';
            Editable = false;
        }
        field(4; "Current Career Stage"; Enum "Career Stage")
        {
            Caption = 'Current Career Stage';
            ToolTip = 'Specifies the current career stage of the fighter.';
        }
        field(5; "Recommended Career Stage"; Enum "Career Stage")
        {
            Caption = 'Recommended Career Stage';
            ToolTip = 'Specifies the recommended career stage based on evaluation.';
        }
        field(10; "Evaluation Date"; Date)
        {
            Caption = 'Evaluation Date';
            ToolTip = 'Specifies the date of the career transition evaluation.';
        }
        field(11; "Readiness Score"; Decimal)
        {
            Caption = 'Readiness Score';
            DecimalPlaces = 2;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the transition readiness score (0-100).';
        }
        field(20; "Age Factor"; Decimal)
        {
            Caption = 'Age Factor';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the age component of the readiness score (weighted).';
        }
        field(21; "Injury Factor"; Decimal)
        {
            Caption = 'Injury Factor';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the injury burden component of the readiness score (weighted).';
        }
        field(22; "Performance Factor"; Decimal)
        {
            Caption = 'Performance Factor';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the performance trend component (declining = higher readiness).';
        }
        field(23; "Skills Factor"; Decimal)
        {
            Caption = 'Skills Factor';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the transferable skills component of the readiness score.';
        }
        field(30; "Target Role"; Text[100])
        {
            Caption = 'Target Role';
            ToolTip = 'Specifies the target career role (e.g., Trainer, Guard, Arena Staff).';
        }
        field(31; "Target Role Skills Gap"; Text[250])
        {
            Caption = 'Target Role Skills Gap';
            ToolTip = 'Specifies skills gaps for the target role.';
        }
        field(32; "Transition Recommendation"; Text[250])
        {
            Caption = 'Transition Recommendation';
            ToolTip = 'Specifies the career transition recommendation.';
        }
        field(40; "Legacy Recognition"; Text[250])
        {
            Caption = 'Legacy Recognition';
            ToolTip = 'Specifies the fighters legacy and recognition notes.';
        }
        field(41; "Retirement Date"; Date)
        {
            Caption = 'Retirement Date';
            ToolTip = 'Specifies the planned or actual retirement date.';
        }
        field(42; "Post-Career Status"; Text[100])
        {
            Caption = 'Post-Career Status';
            ToolTip = 'Specifies the post-arena career status (e.g., Active in Guard Service).';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Fighter; "Fighter Resource No.", "Evaluation Date")
        {
        }
        key(ReadinessKey; "Readiness Score")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Fighter Name", "Current Career Stage", "Readiness Score", "Target Role")
        {
        }
    }
}
