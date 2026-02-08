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
    AboutTitle = 'About Routes';
    AboutText = 'View and manage supply routes between locations. Use filters to find routes by origin, destination, difficulty, transport mode, or seasonal availability and drill down for details.';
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
                }
                field("Destination Location Code"; Rec."Destination Location Code")
                {
                    ApplicationArea = All;
                }
                field("Origin City Code"; Rec."Origin City Code")
                {
                    ApplicationArea = All;
                }
                field("Destination City Code"; Rec."Destination City Code")
                {
                    ApplicationArea = All;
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
                }
                field("Transport Mode"; Rec."Transport Mode")
                {
                    ApplicationArea = All;
                }
                field("Seasonal Availability"; Rec."Seasonal Availability")
                {
                    ApplicationArea = All;
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                }
                field("No. of Segments"; Rec."No. of Segments")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
