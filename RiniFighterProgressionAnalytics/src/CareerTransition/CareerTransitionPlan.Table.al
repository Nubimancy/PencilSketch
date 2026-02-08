namespace Nubimancy.FighterProgression.CareerTransition;

using Nubimancy.FighterProgression.FighterProfile;

table 54006 CareerTransitionPlan
{
    Caption = 'Career Transition Plan';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this career transition plan.';
        }
        field(2; FighterResourceNo.; Code[20])
        {
            Caption = 'Fighter Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the fighter.';
        }
        field(3; FighterName; Text[100])
        {
            Caption = 'Fighter Name';
            ToolTip = 'Specifies the name of the fighter.';
            Editable = false;
        }
        field(4; CurrentCareerStage; Enum "Career Stage")
        {
            Caption = 'Current Career Stage';
            ToolTip = 'Specifies the current career stage of the fighter.';
        }
        field(5; RecommendedCareerStage; Enum "Career Stage")
        {
            Caption = 'Recommended Career Stage';
            ToolTip = 'Specifies the recommended career stage based on evaluation.';
        }
        field(10; EvaluationDate; Date)
        {
            Caption = 'Evaluation Date';
            ToolTip = 'Specifies the date of the career transition evaluation.';
        }
        field(11; ReadinessScore; Decimal)
        {
            Caption = 'Readiness Score';
            DecimalPlaces = 2;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the transition readiness score (0-100).';
        }
        field(20; AgeFactor; Decimal)
        {
            Caption = 'Age Factor';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the age component of the readiness score (weighted).';
        }
        field(21; InjuryFactor; Decimal)
        {
            Caption = 'Injury Factor';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the injury burden component of the readiness score (weighted).';
        }
        field(22; PerformanceFactor; Decimal)
        {
            Caption = 'Performance Factor';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the performance trend component (declining = higher readiness).';
        }
        field(23; SkillsFactor; Decimal)
        {
            Caption = 'Skills Factor';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the transferable skills component of the readiness score.';
        }
        field(30; TargetRole; Enum PostCareerRole)
        {
            Caption = 'Target Role';
            ToolTip = 'Specifies the target post-career role (Instructor, Coach, Scout, etc.).';
        }
        field(31; TargetRoleSkillsGap; Text[250])
        {
            Caption = 'Target Role Skills Gap';
            ToolTip = 'Specifies skills gaps for the target role.';
        }
        field(32; TransitionRecommendation; Text[250])
        {
            Caption = 'Transition Recommendation';
            ToolTip = 'Specifies the career transition recommendation.';
        }
        field(40; LegacyRecognition; Text[250])
        {
            Caption = 'Legacy Recognition';
            ToolTip = 'Specifies the fighters legacy and recognition notes.';
        }
        field(41; RetirementDate; Date)
        {
            Caption = 'Retirement Date';
            ToolTip = 'Specifies the planned or actual retirement date.';
        }
        field(42; Post-CareerStatus; Enum CareerStatus)
        {
            Caption = 'Post-Career Status';
            ToolTip = 'Specifies the post-arena career status (Active, Retired, Transitioning).';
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
