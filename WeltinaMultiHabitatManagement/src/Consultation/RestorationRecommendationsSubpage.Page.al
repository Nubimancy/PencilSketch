namespace Nubimancy.MultiHabitat.Consultation;

/// <summary>
/// Subpage for displaying and editing restoration recommendation lines within
/// the HabitatRestorationConsultationCard. Embedded as a part on the consultation card.
/// </summary>
page 58016 "Restoration Recommendations Subpage"
{
    Caption = 'Recommendation Lines';
    PageType = ListPart;
    SourceTable = "Restoration Recommendation Line";
    ApplicationArea = 'Nubimancy-Conservation';

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(LineNo; Rec.LineNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the line number.';
                }
                field(RecommendationCategory; Rec.RecommendationCategory)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the category of this recommendation.';
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    StyleExpr = PriorityStyle;
                    ToolTip = 'Specifies the priority (1 = highest).';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the full text of the recommendation.';
                }
                field(EstimatedCost; Rec.EstimatedCost)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the estimated cost to implement this recommendation.';
                }
                field(CurrencyCode; Rec.CurrencyCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the currency code.';
                }
                field(TimeframeMonths; Rec.TimeframeMonths)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the recommended implementation timeframe in months.';
                }
            }
        }
    }

    var
        PriorityStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.Priority of
            1:
                PriorityStyle := 'Unfavorable';
            2:
                PriorityStyle := 'Attention';
            else
                PriorityStyle := 'None';
        end;
    end;
}
