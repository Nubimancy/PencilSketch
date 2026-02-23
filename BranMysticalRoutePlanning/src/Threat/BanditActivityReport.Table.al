namespace Nubimancy.MysticalRoute.Threat;

/// <summary>
/// Records bandit activity intelligence for specific territories linked to route segments.
/// RouteHazardMonitor reads active unresolved reports to flag affected route segments
/// and suggest alternative routing.
/// </summary>
table 50021 BanditActivityReport
{
    Caption = 'Bandit Activity Report';
    DataClassification = CustomerContent;
    LookupPageId = BanditActivityReportList;
    DrillDownPageId = BanditActivityReportList;

    fields
    {
        field(1; ReportNo; Code[20])
        {
            Caption = 'Report No.';
            ToolTip = 'Specifies the unique identifier for this bandit activity report.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(10; TerritoryCode; Code[20])
        {
            Caption = 'Territory Code';
            ToolTip = 'Specifies the territory or zone where bandit activity has been observed.';
            DataClassification = CustomerContent;
        }
        field(11; RouteSegmentRouteCode; Code[20])
        {
            Caption = 'Route Segment Route Code';
            ToolTip = 'Specifies the route code of the affected route segment, if known.';
            DataClassification = CustomerContent;
        }
        field(12; RouteSegmentNo; Integer)
        {
            Caption = 'Route Segment No.';
            ToolTip = 'Specifies the segment number on the affected route.';
            DataClassification = CustomerContent;
        }
        field(20; Severity; Enum ThreatSeverity)
        {
            Caption = 'Severity';
            ToolTip = 'Specifies the assessed severity of this bandit activity. Critical and High trigger automatic route hazard flags.';
            DataClassification = CustomerContent;
        }
        field(30; Source; Text[100])
        {
            Caption = 'Source';
            ToolTip = 'Specifies the intelligence source for this report (e.g., caravan captain, guild informant, local authority).';
            DataClassification = CustomerContent;
        }
        field(40; ReportedDate; Date)
        {
            Caption = 'Reported Date';
            ToolTip = 'Specifies the date this activity was reported.';
            DataClassification = CustomerContent;
        }
        field(50; Resolved; Boolean)
        {
            Caption = 'Resolved';
            ToolTip = 'Specifies whether this bandit threat has been resolved. Resolved reports are excluded from route hazard monitoring.';
            DataClassification = CustomerContent;
        }
        field(51; ResolvedDate; Date)
        {
            Caption = 'Resolved Date';
            ToolTip = 'Specifies the date on which this threat was resolved.';
            DataClassification = CustomerContent;
        }
        field(60; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional intelligence notes about this bandit activity.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; ReportNo)
        {
            Clustered = true;
        }
        key(ActiveThreatKey; Resolved, Severity)
        {
            // RouteHazardMonitor filters on Resolved = false to find active threats
        }
        key(TerritoryKey; TerritoryCode, Resolved)
        {
        }
        key(RouteSegmentKey; RouteSegmentRouteCode, RouteSegmentNo)
        {
        }
        key(DateKey; ReportedDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ReportNo, TerritoryCode, Severity, ReportedDate, Resolved)
        {
        }
    }
}
