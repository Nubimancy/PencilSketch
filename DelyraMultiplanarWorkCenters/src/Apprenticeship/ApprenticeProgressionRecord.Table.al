namespace Nubimancy.MultiPlanar.Apprenticeship;

table 59007 ApprenticeProgressionRecord
{
    Caption = 'Apprentice Progression Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; RecordNo; Integer)
        {
            Caption = 'Record No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this progression record.';
        }
        field(2; RegistrationNo; Code[20])
        {
            Caption = 'Registration No.';
            NotBlank = true;
            TableRelation = ApprenticeRegistration.RegistrationNo;
            ToolTip = 'Specifies the apprentice registration this record belongs to.';
        }
        field(10; Stage; Text[100])
        {
            Caption = 'Stage';
            NotBlank = true;
            ToolTip = 'Specifies the name of the progression stage completed (e.g., Basic Rune Theory, Mana Channelling, Dimensional Attunement).';
        }
        field(20; AssessmentScore; Decimal)
        {
            Caption = 'Assessment Score';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the assessment score achieved for this stage (0-100).';
        }
        field(30; CompletedDate; Date)
        {
            Caption = 'Completed Date';
            ToolTip = 'Specifies the date this progression stage was completed.';
        }
        field(40; Notes; Text[500])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies assessor notes or comments about this stage completion.';
        }
        field(50; PassedAssessment; Boolean)
        {
            Caption = 'Passed Assessment';
            ToolTip = 'Specifies whether the apprentice passed the stage assessment (score >= 60).';

            trigger OnValidate()
            begin
                // Score threshold is 60 for a passing grade
                Rec.PassedAssessment := Rec.AssessmentScore >= 60;
            end;
        }
    }

    keys
    {
        key(PK; RecordNo)
        {
            Clustered = true;
        }
        key(ByRegistration; RegistrationNo, CompletedDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; RecordNo, RegistrationNo, Stage, CompletedDate)
        {
        }
    }
}
