namespace Nubimancy.MultiPlanar.Apprenticeship;

page 59008 ApprenticeProgressionList
{
    Caption = 'Apprentice Progression';
    PageType = ListPart;
    SourceTable = ApprenticeProgressionRecord;
    ApplicationArea = 'Nubimancy-Workshop';
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(RecordNo; Rec.RecordNo)
                {
                    Caption = 'Record No.';
                    ToolTip = 'Specifies the entry number.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    Visible = false;
                }
                field(Stage; Rec.Stage)
                {
                    Caption = 'Stage';
                    ToolTip = 'Specifies the progression stage completed.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(AssessmentScore; Rec.AssessmentScore)
                {
                    Caption = 'Assessment Score';
                    ToolTip = 'Specifies the assessment score (0-100).';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(PassedAssessment; Rec.PassedAssessment)
                {
                    Caption = 'Passed';
                    ToolTip = 'Specifies whether the stage assessment was passed.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    Editable = false;
                }
                field(CompletedDate; Rec.CompletedDate)
                {
                    Caption = 'Completed Date';
                    ToolTip = 'Specifies when the stage was completed.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(Notes; Rec.Notes)
                {
                    Caption = 'Notes';
                    ToolTip = 'Specifies assessor notes about this stage.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
            }
        }
    }
}
