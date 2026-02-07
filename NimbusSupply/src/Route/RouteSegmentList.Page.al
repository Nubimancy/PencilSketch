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
                }
                field("Sequence Order"; Rec."Sequence Order")
                {
                    ApplicationArea = All;
                }
                field("From Location Code"; Rec."From Location Code")
                {
                    ApplicationArea = All;
                }
                field("To Location Code"; Rec."To Location Code")
                {
                    ApplicationArea = All;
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
                }
                field("Transport Mode"; Rec."Transport Mode")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
