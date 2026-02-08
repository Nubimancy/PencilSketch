namespace Nubimancy.MysticalRoute.Portal;

/// <summary>
/// Browse available portal services with capacity and pricing.
/// </summary>
page 50002 "Portal Service List"
{
    ApplicationArea = All;
    Caption = 'Portal Services';
    PageType = List;
    AboutTitle = 'About Portal Services';
    AboutText = 'Browse available portal services with provider names, origin and destination cities, capacity limits, pricing, dimensional capability, and operational status for mystical routing.';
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
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Provider Name"; Rec."Provider Name")
                {
                    ApplicationArea = All;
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
                }
                field("Base Cost"; Rec."Base Cost")
                {
                    ApplicationArea = All;
                }
                field("Max Weight (kg)"; Rec."Max Weight (kg)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum weight capacity.';
                }
                field("Daily Capacity"; Rec."Daily Capacity")
                {
                    ApplicationArea = All;
                }
                field("Dimensional Capable"; Rec."Dimensional Capable")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
