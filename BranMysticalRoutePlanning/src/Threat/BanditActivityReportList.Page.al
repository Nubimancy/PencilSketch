namespace Nubimancy.MysticalRoute.Threat;

/// <summary>
/// List page for reviewing and entering bandit activity threat intelligence.
/// Intelligence officers use this page to record new reports; RouteHazardMonitor
/// reads unresolved records to automatically flag affected route segments.
/// </summary>
page 50034 BanditActivityReportList
{
    ApplicationArea = 'Nubimancy-Logistics';
    Caption = 'Bandit Activity Reports';
    PageType = List;
    AboutTitle = 'About Bandit Activity Reports';
    AboutText = 'Record bandit and threat intelligence here. Active (unresolved) reports with High or Critical severity automatically trigger hazard flags on their associated route segments and prompt the route planner to consider alternative routing.';
    SourceTable = BanditActivityReport;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ReportNo; Rec.ReportNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the unique report identifier.';
                }
                field(TerritoryCode; Rec.TerritoryCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the territory where activity was observed.';
                }
                field(RouteSegmentRouteCode; Rec.RouteSegmentRouteCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the affected route code.';
                }
                field(RouteSegmentNo; Rec.RouteSegmentNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the affected segment number on the route.';
                }
                field(Severity; Rec.Severity)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the threat severity level.';
                    StyleExpr = SeverityStyle;
                }
                field(Source; Rec.Source)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the intelligence source.';
                }
                field(ReportedDate; Rec.ReportedDate)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies when the activity was reported.';
                }
                field(Resolved; Rec.Resolved)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies whether this threat has been resolved.';
                }
                field(ResolvedDate; Rec.ResolvedDate)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the resolution date.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies additional intelligence notes.';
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
                ToolTip = 'Marks the selected bandit activity report as resolved, removing it from active route hazard monitoring.';
                Image = Approve;
                Enabled = not Rec.Resolved;

                trigger OnAction()
                begin
                    Rec.Validate(Resolved, true);
                    Rec.Validate(ResolvedDate, Today());
                    Rec.Modify(true);
                end;
            }
            action(CheckRouteHazards)
            {
                ApplicationArea = 'Nubimancy-Logistics';
                Caption = 'Check Route Hazards';
                ToolTip = 'Runs the route hazard monitor against the route referenced by the selected report to identify all affected segments.';
                Image = Warning;

                trigger OnAction()
                var
                    HazardMonitor: Codeunit RouteHazardMonitor;
                    HazardFound: Boolean;
                begin
                    if Rec.RouteSegmentRouteCode = '' then begin
                        Message('No route code specified on this report. Assign a route segment first.');
                        exit;
                    end;
                    HazardFound := HazardMonitor.CheckRouteForHazards(Rec.RouteSegmentRouteCode);
                    if HazardFound then
                        Message('Hazards detected on route %1. Review affected segments.', Rec.RouteSegmentRouteCode)
                    else
                        Message('No active hazards found on route %1.', Rec.RouteSegmentRouteCode);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
                actionref(MarkResolved_Promoted; MarkResolved) { }
                actionref(CheckRouteHazards_Promoted; CheckRouteHazards) { }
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
