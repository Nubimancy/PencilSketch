namespace Nubimancy.MysticalRoute.Portal;

/// <summary>
/// Card page to view and edit portal service details.
/// </summary>
page 50007 "Portal Service Card"
{
    ApplicationArea = All;
    Caption = 'Portal Service Card';
    PageType = Card;
    SourceTable = "Portal Service";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for this portal service.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of this portal service.';
                }
                field("Provider Name"; Rec."Provider Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the portal service provider.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of this portal service.';
                }
            }
            group(Route)
            {
                Caption = 'Route';

                field("Origin City Code"; Rec."Origin City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the origin city.';
                }
                field("Destination City Code"; Rec."Destination City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination city.';
                }
                field("Origin Location Code"; Rec."Origin Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the origin location.';
                }
                field("Destination Location Code"; Rec."Destination Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination location.';
                }
            }
            group(Pricing)
            {
                Caption = 'Pricing';

                field("Base Cost"; Rec."Base Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base cost.';
                }
                field("Cost per kg"; Rec."Cost per kg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost per kilogram.';
                }
            }
            group(Capacity)
            {
                Caption = 'Capacity';

                field("Max Weight (kg)"; Rec."Max Weight (kg)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum weight capacity.';
                }
                field("Max Volume (cbm)"; Rec."Max Volume (cbm)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum volume capacity.';
                }
                field("Daily Capacity"; Rec."Daily Capacity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum reservations per day.';
                }
                field("Creature Restrictions"; Rec."Creature Restrictions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies creature transport restrictions.';
                }
            }
            group(Operations)
            {
                Caption = 'Operations';

                field("Transit Time (Minutes)"; Rec."Transit Time (Minutes)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies portal transit time in minutes.';
                }
                field("Dimensional Capable"; Rec."Dimensional Capable")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies cross-dimensional capability.';
                }
                field("Operating Hours Start"; Rec."Operating Hours Start")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies operating hours start.';
                }
                field("Operating Hours End"; Rec."Operating Hours End")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies operating hours end.';
                }
                field("Maintenance Day"; Rec."Maintenance Day")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies regular maintenance day.';
                }
            }
        }
    }
}
