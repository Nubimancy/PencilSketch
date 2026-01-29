namespace Nubimancy.MysticalRoute.Portal;

/// <summary>
/// Browse available portal services with capacity and pricing.
/// </summary>
page 50002 "Portal Service List"
{
    ApplicationArea = All;
    Caption = 'Portal Services';
    PageType = List;
    SourceTable = "Portal Service";
    UsageCategory = Lists;
    CardPageId = "Portal Service Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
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
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of this portal service.';
                }
                field("Base Cost"; Rec."Base Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base cost for using this portal service.';
                }
                field("Max Weight (kg)"; Rec."Max Weight (kg)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum weight capacity.';
                }
                field("Daily Capacity"; Rec."Daily Capacity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of reservations per day.';
                }
                field("Dimensional Capable"; Rec."Dimensional Capable")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this portal supports cross-dimensional transport.';
                }
            }
        }
    }
}
