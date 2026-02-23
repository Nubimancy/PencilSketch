namespace Nubimancy.MysticalRoute.Weather;

using Nubimancy.MysticalRoute.Threat;

/// <summary>
/// Records individual weather events against route segments.
/// Replaces the single weather-status flag on routes with event-driven, historically
/// auditable observations. Multiple concurrent weather events per segment are supported.
/// Route planning pages show active (unresolved) observations as a FactBox.
/// </summary>
table 50023 WeatherObservation
{
    Caption = 'Weather Observation';
    DataClassification = CustomerContent;
    LookupPageId = WeatherObservationList;
    DrillDownPageId = WeatherObservationList;

    fields
    {
        field(1; ObservationNo; Code[20])
        {
            Caption = 'Observation No.';
            ToolTip = 'Specifies the unique identifier for this weather observation.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(10; RouteSegmentRouteCode; Code[20])
        {
            Caption = 'Route Segment Route Code';
            ToolTip = 'Specifies the route code of the affected route segment.';
            DataClassification = CustomerContent;
        }
        field(11; RouteSegmentNo; Integer)
        {
            Caption = 'Route Segment No.';
            ToolTip = 'Specifies the segment number on the affected route.';
            DataClassification = CustomerContent;
        }
        field(20; ConditionType; Enum WeatherConditionType)
        {
            Caption = 'Condition Type';
            ToolTip = 'Specifies the type of weather condition observed.';
            DataClassification = CustomerContent;
        }
        field(30; Severity; Enum ThreatSeverity)
        {
            Caption = 'Severity';
            ToolTip = 'Specifies the severity of this weather condition and its expected impact on route safety and transit time.';
            DataClassification = CustomerContent;
        }
        field(40; ObservedDate; Date)
        {
            Caption = 'Observed Date';
            ToolTip = 'Specifies the date on which this weather condition was observed.';
            DataClassification = CustomerContent;
        }
        field(50; Observer; Text[100])
        {
            Caption = 'Observer';
            ToolTip = 'Specifies who reported this weather observation (e.g., caravan captain, weather watcher, scrying report).';
            DataClassification = CustomerContent;
        }
        field(60; Resolved; Boolean)
        {
            Caption = 'Resolved';
            ToolTip = 'Specifies whether this weather condition has passed. Resolved observations are excluded from the active route hazard display.';
            DataClassification = CustomerContent;
        }
        field(70; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional details about the weather condition.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; ObservationNo)
        {
            Clustered = true;
        }
        key(ActiveWeatherKey; Resolved, RouteSegmentRouteCode, RouteSegmentNo)
        {
            // Optimised for route FactBox queries filtering on Resolved = false for a specific segment
        }
        key(DateKey; ObservedDate, Resolved)
        {
        }
        key(SeverityKey; Severity, Resolved)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ObservationNo, RouteSegmentRouteCode, RouteSegmentNo, ConditionType, Severity, ObservedDate)
        {
        }
    }
}
