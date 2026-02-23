namespace Nubimancy.MultiHabitat.Survey;

/// <summary>
/// Subpage for displaying and editing ecological survey finding lines within
/// the EcologicalSurveyCard. Allows warden teams to record each discrete finding
/// with severity, description, and recommended follow-up action.
/// </summary>
page 58019 "Survey Finding Subpage"
{
    Caption = 'Survey Findings';
    PageType = ListPart;
    SourceTable = "Survey Finding";
    ApplicationArea = 'Nubimancy-Conservation';

    layout
    {
        area(Content)
        {
            repeater(Findings)
            {
                field(LineNo; Rec.LineNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the line number.';
                }
                field(FindingCategory; Rec.FindingCategory)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the category of this finding.';
                }
                field(Severity; Rec.Severity)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    StyleExpr = SeverityStyle;
                    ToolTip = 'Specifies the severity (1 = minor, 5 = critical).';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the detailed description of this finding.';
                }
                field(RecommendedAction; Rec.RecommendedAction)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the recommended remediation or monitoring action.';
                }
                field(FollowUpRequired; Rec.FollowUpRequired)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies whether a follow-up is required.';
                }
                field(FollowUpDueDate; Rec.FollowUpDueDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the due date for the required follow-up.';
                }
            }
        }
    }

    var
        SeverityStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.Severity of
            5:
                SeverityStyle := 'Unfavorable';
            4:
                SeverityStyle := 'Attention';
            3:
                SeverityStyle := 'Ambiguous';
            else
                SeverityStyle := 'None';
        end;
    end;
}
