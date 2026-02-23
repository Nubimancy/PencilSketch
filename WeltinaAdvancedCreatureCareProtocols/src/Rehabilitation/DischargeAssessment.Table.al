namespace Nubimancy.CreatureCare.Rehabilitation;

table 56012 DischargeAssessment
{
    Caption = 'Discharge Assessment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; AssessmentNo.; Code[20])
        {
            Caption = 'Assessment No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this discharge assessment.';
        }
        field(2; CaseNo.; Code[20])
        {
            Caption = 'Case No.';
            TableRelation = "Rehabilitation Case".CaseNo.;
            ToolTip = 'Specifies the rehabilitation case this assessment belongs to.';
        }
        field(10; AssessmentDate; Date)
        {
            Caption = 'Assessment Date';
            ToolTip = 'Specifies the date this discharge assessment was performed.';
        }
        field(11; Assessor; Text[100])
        {
            Caption = 'Assessor';
            ToolTip = 'Specifies the name of the veterinarian or warden who conducted the assessment.';
        }
        field(20; Outcome; Enum DischargeOutcome)
        {
            Caption = 'Outcome';
            ToolTip = 'Specifies the discharge outcome determined by this assessment.';
        }
        field(30; ReleaseLocation; Text[100])
        {
            Caption = 'Release Location';
            ToolTip = 'Specifies the geographic location where the creature will be released (for Released outcome).';
        }
        field(31; TransferDestination; Text[100])
        {
            Caption = 'Transfer Destination';
            ToolTip = 'Specifies the facility or preserve the creature is transferred to (for Transferred outcome).';
        }
        field(40; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes from the discharge assessment, including post-release monitoring requirements.';
        }
    }

    keys
    {
        key(PK; AssessmentNo.)
        {
            Clustered = true;
        }
        key(CaseKey; CaseNo., AssessmentDate)
        {
        }
        key(OutcomeKey; Outcome)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; AssessmentNo., CaseNo., AssessmentDate, Outcome)
        {
        }
    }
}
