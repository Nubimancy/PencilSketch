namespace Nubimancy.Supply.Route;

using Nubimancy.Supply.Setup;
using Nubimancy.Supply.Logistics;

/// <summary>
/// List part page for viewing and managing route segments within a route.
/// </summary>
page 81012 RouteSegmentList
{
    Caption = 'Route Segments';
    PageType = ListPart;
    SourceTable = RouteSegment;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Segments)
            {
                field("Segment No."; Rec."Segment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the segment number within the route.';
                }
                field("Sequence Order"; Rec."Sequence Order")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order of this segment in the route sequence.';
                }
                field("From Location Code"; Rec."From Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the starting location for this segment.';
                }
                field("To Location Code"; Rec."To Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ending location for this segment.';
                }
                field("Distance (km)"; Rec."Distance (km)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the distance of this segment in kilometers.';
                }
                field("Transit Time (Hours)"; Rec."Transit Time (Hours)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the transit time for this segment in hours.';
                }
                field("Difficulty Level"; Rec."Difficulty Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty level of this segment.';
                }
                field("Transport Mode"; Rec."Transport Mode")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the transport mode for this segment.';
                }
            }
        }
    }
}
