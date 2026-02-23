namespace Nubimancy.MysticalRoute.Weather;

/// <summary>
/// List page for entering and reviewing weather observations per route segment.
/// Designed to be surfaced as a FactBox on the Route Card page for active observations,
/// and as a standalone administrative list for historical review.
/// </summary>
page 50036 WeatherObservationList
{
    ApplicationArea = 'Nubimancy-Logistics';
    Caption = 'Weather Observations';
    PageType = List;
    AboutTitle = 'About Weather Observations';
    AboutText = 'Record individual weather events against specific route segments. Unlike a single status flag, each observation is a permanent, auditable record. Active (unresolved) observations surface as hazard indicators on the Route Card FactBox. Multiple concurrent conditions per segment are fully supported.';
    SourceTable = WeatherObservation;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ObservationNo; Rec.ObservationNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the unique observation identifier.';
                }
                field(RouteSegmentRouteCode; Rec.RouteSegmentRouteCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the affected route.';
                }
                field(RouteSegmentNo; Rec.RouteSegmentNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the affected segment number.';
                }
                field(ConditionType; Rec.ConditionType)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the type of weather condition.';
                }
                field(Severity; Rec.Severity)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the severity of the weather event.';
                    StyleExpr = SeverityStyle;
                }
                field(ObservedDate; Rec.ObservedDate)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies when this condition was observed.';
                }
                field(Observer; Rec.Observer)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies who reported this condition.';
                }
                field(Resolved; Rec.Resolved)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies whether this condition has passed.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies additional details.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkResolved)
            {
                ApplicationArea = 'Nubimancy-Logistics';
                Caption = 'Mark Resolved';
                ToolTip = 'Marks this weather observation as resolved, removing it from the active hazard display.';
                Image = Approve;
                Enabled = not Rec.Resolved;

                trigger OnAction()
                begin
                    Rec.Validate(Resolved, true);
                    Rec.Modify(true);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
                actionref(MarkResolved_Promoted; MarkResolved) { }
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
            Rec.Severity::Low:
                SeverityStyle := 'Standard';
            else
                SeverityStyle := 'Standard';
        end;
    end;
}
