namespace Nubimancy.Supply.Route;

using Nubimancy.Supply.Setup;
using Nubimancy.Supply.Logistics;

/// <summary>
/// List page for viewing and managing supply routes.
/// </summary>
page 81010 RouteList
{
    Caption = 'Routes';
    PageType = List;
    SourceTable = RouteHeader;
    CardPageId = RouteCard;
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Routes)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for the route.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the route.';
                }
                field("Origin Location Code"; Rec."Origin Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the origin location for the route.';
                }
                field("Destination Location Code"; Rec."Destination Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination location for the route.';
                }
                field("Origin City Code"; Rec."Origin City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the origin city for the route.';
                }
                field("Destination City Code"; Rec."Destination City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination city for the route.';
                }
                field("Distance (km)"; Rec."Distance (km)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total distance of the route in kilometers.';
                }
                field("Estimated Transit Time (Hours)"; Rec."Estimated Transit Time (Hours)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated transit time in hours.';
                }
                field("Difficulty Level"; Rec."Difficulty Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty level of the route, affecting cost and transit time.';
                }
                field("Transport Mode"; Rec."Transport Mode")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary transport mode for the route.';
                }
                field("Seasonal Availability"; Rec."Seasonal Availability")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the route is only available seasonally.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the route is active and can be used.';
                }
                field("No. of Segments"; Rec."No. of Segments")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of segments in the route.';
                }
            }
        }
    }
}
