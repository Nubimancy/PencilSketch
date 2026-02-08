namespace Nubimancy.Supply.Route;

using Nubimancy.Supply.Setup;
using Nubimancy.Supply.Logistics;

/// <summary>
/// Card page for viewing and editing supply route details.
/// </summary>
page 81011 RouteCard
{
    Caption = 'Route Card';
    PageType = Card;
    AboutTitle = 'About Route';
    AboutText = 'View and edit detailed information for a supply route. Configure route details, segments, transport modes, difficulty levels, and seasonal availability. Navigate related records using the navigation pane.';
    SourceTable = RouteHeader;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the route is active and can be used.';
                }
                field("Seasonal Availability"; Rec."Seasonal Availability")
                {
                    ApplicationArea = All;
                }
            }

            group("Route Details")
            {
                Caption = 'Route Details';

                field("Origin Location Code"; Rec."Origin Location Code")
                {
                    ApplicationArea = All;
                }
                field("Origin City Code"; Rec."Origin City Code")
                {
                    ApplicationArea = All;
                }
                field("Destination Location Code"; Rec."Destination Location Code")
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
                field("No. of Segments"; Rec."No. of Segments")
                {
                    ApplicationArea = All;
                }
            }

            part(Segments; RouteSegmentList)
            {
                ApplicationArea = All;
                Caption = 'Segments';
                SubPageLink = "Route Code" = field(Code);
            }
        }
    }
}
