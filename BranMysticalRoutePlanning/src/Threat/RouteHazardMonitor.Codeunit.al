namespace Nubimancy.MysticalRoute.Threat;

using Nubimancy.MysticalRoute.Route;

/// <summary>
/// Cross-references active BanditActivityReport records against route segments.
/// Sets a hazard flag on affected segments and optionally triggers a re-routing suggestion
/// when a High or Critical threat is detected.
/// </summary>
codeunit 50026 RouteHazardMonitor
{
    /// <summary>
    /// Evaluates all active (unresolved) bandit reports against the segments of the specified route.
    /// Returns true if any hazard was found; callers can use this to prompt re-routing.
    /// </summary>
    procedure CheckRouteForHazards(RouteCode: Code[20]): Boolean
    var
        SegmentDetail: Record "Route Segment Detail";
        BanditReport: Record BanditActivityReport;
        HazardFound: Boolean;
    begin
        HazardFound := false;
        SegmentDetail.SetRange(RouteCode, RouteCode);
        if not SegmentDetail.FindSet() then
            exit(false);

        repeat
            // Check if any active bandit report references this segment directly
            BanditReport.SetRange(RouteSegmentRouteCode, RouteCode);
            BanditReport.SetRange(RouteSegmentNo, SegmentDetail.SegmentNo);
            BanditReport.SetRange(Resolved, false);
            if not BanditReport.IsEmpty() then begin
                HazardFound := true;
                // Elevation of hazard: Critical or High severity warrants a re-routing proposal
                BanditReport.SetFilter(Severity, '%1|%2',
                    BanditReport.Severity::Critical,
                    BanditReport.Severity::High);
                if not BanditReport.IsEmpty() then
                    ProposeAlternativeRoute(RouteCode, SegmentDetail.SegmentNo);
            end;
        until SegmentDetail.Next() = 0;

        exit(HazardFound);
    end;

    /// <summary>
    /// Returns the highest severity active bandit threat on a given route segment.
    /// Returns ThreatSeverity::Low when no threat exists (lowest enum value = no concern).
    /// </summary>
    procedure GetSegmentMaxThreatSeverity(RouteCode: Code[20]; SegmentNo: Integer): Enum ThreatSeverity
    var
        BanditReport: Record BanditActivityReport;
        MaxSeverity: Enum ThreatSeverity;
    begin
        MaxSeverity := MaxSeverity::Low;

        BanditReport.SetRange(RouteSegmentRouteCode, RouteCode);
        BanditReport.SetRange(RouteSegmentNo, SegmentNo);
        BanditReport.SetRange(Resolved, false);
        if BanditReport.FindSet() then
            repeat
                // Track the highest severity across all active reports for this segment
                if BanditReport.Severity.AsInteger() > MaxSeverity.AsInteger() then
                    MaxSeverity := BanditReport.Severity;
            until BanditReport.Next() = 0;

        exit(MaxSeverity);
    end;

    /// <summary>
    /// Resolves all active bandit reports linked to a route segment (e.g., after a military patrol).
    /// </summary>
    procedure ResolveSegmentThreats(RouteCode: Code[20]; SegmentNo: Integer)
    var
        BanditReport: Record BanditActivityReport;
    begin
        BanditReport.SetRange(RouteSegmentRouteCode, RouteCode);
        BanditReport.SetRange(RouteSegmentNo, SegmentNo);
        BanditReport.SetRange(Resolved, false);
        if BanditReport.FindSet() then
            repeat
                BanditReport.Resolved := true;
                BanditReport.ResolvedDate := Today();
                BanditReport.Modify(true);
            until BanditReport.Next() = 0;
    end;

    /// <summary>
    /// Raises an integration event signalling that an alternative route should be proposed
    /// for a hazardous segment. UI or calling code should surface this to the planner.
    /// </summary>
    local procedure ProposeAlternativeRoute(RouteCode: Code[20]; SegmentNo: Integer)
    begin
        // In the full implementation, raise an integration event here so that
        // AdvancedRouteCalculator or the route planning workspace can respond
        // by suggesting alternative segments. For now this is a hook placeholder.
        OnAlternativeRouteRequired(RouteCode, SegmentNo);
    end;

    /// <summary>
    /// Integration event raised when a High or Critical threat requires the planner to
    /// consider an alternative route for the affected segment.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAlternativeRouteRequired(RouteCode: Code[20]; SegmentNo: Integer)
    begin
    end;
}
