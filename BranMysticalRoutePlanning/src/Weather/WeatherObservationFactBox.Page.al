namespace Nubimancy.MysticalRoute.Weather;

/// <summary>
/// FactBox showing active (unresolved) weather observations for a route segment.
/// Intended for embedding on the Route Card and Route Planning Workspace pages.
/// Filter by SubPageLink on RouteSegmentRouteCode and/or Resolved = false.
/// </summary>
page 50037 WeatherObservationFactBox
{
    ApplicationArea = 'Nubimancy-Logistics';
    Caption = 'Active Weather Observations';
    PageType = ListPart;
    SourceTable = WeatherObservation;

    layout
    {
        area(Content)
        {
            repeater(Observations)
            {
                field(RouteSegmentNo; Rec.RouteSegmentNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the affected segment number.';
                }
                field(ConditionType; Rec.ConditionType)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the weather condition type.';
                }
                field(Severity; Rec.Severity)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the severity.';
                    StyleExpr = SeverityStyle;
                }
                field(ObservedDate; Rec.ObservedDate)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the observation date.';
                }
                field(Observer; Rec.Observer)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies who reported this observation.';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetSeverityStyle();
    end;

    var
        SeverityStyle: Text;

    local procedure SetSeverityStyle()
    begin
        case Rec.Severity of
            Rec.Severity::Critical:
                SeverityStyle := 'Unfavorable';
            Rec.Severity::High:
                SeverityStyle := 'Attention';
            Rec.Severity::Moderate:
                SeverityStyle := 'Ambiguous';
            else
                SeverityStyle := 'Standard';
        end;
    end;
}
