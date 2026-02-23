namespace Nubimancy.MysticalRoute.Contested;

/// <summary>
/// Extends RouteSegmentDetail with a contested location reference.
/// Allows route planners to designate which named contested territory a segment crosses,
/// triggering permit validation and active-conflict warnings during route planning.
/// </summary>
tableextension 50030 RouteSegmentContestedExt extends RouteSegmentDetail
{
    fields
    {
        field(50100; PTEContestedLocationCode; Code[20])
        {
            Caption = 'Contested Location Code';
            ToolTip = 'Specifies the named contested territory this route segment crosses, if any. Assigning a location enables permit checks and conflict warnings for this segment.';
            DataClassification = CustomerContent;
            TableRelation = ContestedRouteLocation.LocationCode;
        }
    }
}
