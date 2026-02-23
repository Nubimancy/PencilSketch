namespace Nubimancy.FighterProgression.SecurityConsulting;

page 54029 ThreatAssessmentReportSubform
{
    ApplicationArea = All;
    Caption = 'Threat Assessment Reports';
    PageType = ListPart;
    SourceTable = ThreatAssessmentReport;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(ReportNo.; Rec.ReportNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the report number.';
                }
                field(AssessmentDate; Rec.AssessmentDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assessment date.';
                }
                field(ThreatLevel; Rec.ThreatLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the threat level.';
                    StyleExpr = ThreatLevelStyle;
                }
                field(Assessor; Rec.Assessor)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assessor.';
                }
                field(Findings; Rec.Findings)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assessment findings.';
                }
                field(Recommendations; Rec.Recommendations)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the recommendations.';
                }
                field(Delivered; Rec.Delivered)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the report was delivered.';
                }
                field(DeliveryDate; Rec.DeliveryDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery date.';
                }
                field(ClientAcknowledged; Rec.ClientAcknowledged)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the client acknowledged the report.';
                }
            }
        }
    }

    var
        ThreatLevelStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.ThreatLevel of
            Rec.ThreatLevel::Critical, Rec.ThreatLevel::High:
                ThreatLevelStyle := 'Unfavorable';
            Rec.ThreatLevel::Low:
                ThreatLevelStyle := 'Favorable';
            else
                ThreatLevelStyle := 'Ambiguous';
        end;
    end;
}
