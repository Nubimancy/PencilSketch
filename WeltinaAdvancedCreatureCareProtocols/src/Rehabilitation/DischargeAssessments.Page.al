namespace Nubimancy.CreatureCare.Rehabilitation;

page 56012 DischargeAssessments
{
    ApplicationArea = 'Nubimancy-Conservation';
    Caption = 'Discharge Assessments';
    PageType = ListPart;
    SourceTable = "Discharge Assessment";

    layout
    {
        area(Content)
        {
            repeater(Assessments)
            {
                field(AssessmentNo.; Rec.AssessmentNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the assessment number.';
                }
                field(AssessmentDate; Rec.AssessmentDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date this assessment was performed.';
                }
                field(Assessor; Rec.Assessor)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the assessor who conducted the review.';
                }
                field(Outcome; Rec.Outcome)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the discharge outcome.';
                }
                field(ReleaseLocation; Rec.ReleaseLocation)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the release location for Released outcomes.';
                }
                field(TransferDestination; Rec.TransferDestination)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the transfer destination for Transferred outcomes.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies assessment notes.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewAssessment)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                Caption = 'New Assessment';
                Image = NewDocument;
                ToolTip = 'Creates a new discharge assessment for this rehabilitation case.';

                trigger OnAction()
                var
                    DischargeAssessment: Record "Discharge Assessment";
                begin
                    DischargeAssessment.Init();
                    DischargeAssessment.CaseNo. := Rec.CaseNo.;
                    DischargeAssessment.AssessmentDate := Today();
                    DischargeAssessment.Insert(true);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
