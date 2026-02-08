namespace Nubimancy.CommunityEvent.Transport;

using Nubimancy.CommunityEvent.Transport;

page 64003 "Multi-Modal Route Plan List"
{
    Caption = 'Multi-Modal Route Plans';
    PageType = List;
    AboutTitle = 'About Multi-Modal Route Plans';
    AboutText = 'View route plans combining different transport modes for ale delivery. Compare routes by distance, duration, cost, preservation forecast, and weather status to optimize event supply logistics.';
    SourceTable = "Multi-Modal Route Plan";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Multi-Modal Route Planner";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Route No."; Rec."Route No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                }
                field("Origin Location Code"; Rec."Origin Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the origin.';
                }
                field("Destination Location Code"; Rec."Destination Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination.';
                }
                field("Total Distance (Miles)"; Rec."Total Distance (Miles)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total distance.';
                }
                field("Total Duration (Days)"; Rec."Total Duration (Days)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total duration.';
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total cost.';
                }
                field("Preservation Forecast %"; Rec."Preservation Forecast %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies preservation forecast.';
                }
                field("Primary Route"; Rec."Primary Route")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if primary route.';
                }
                field("Current Weather Status"; Rec."Current Weather Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies weather status.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OptimizeAllRoutes)
            {
                Caption = 'Optimize All Routes';
                ApplicationArea = All;
                ToolTip = 'Optimize all route plans.';
                Image = Reconcile;

                trigger OnAction()
                var
                    RoutePlan: Record "Multi-Modal Route Plan";
                    RouteOptimizer: Codeunit "Multi-Modal Route Optimizer";
                    AllRoutesOptimizedMsg: Label 'All routes optimized.';
                begin
                    if RoutePlan.FindSet() then
                        repeat
                            RouteOptimizer.OptimizeRoute(RoutePlan);
                        until RoutePlan.Next() = 0;

                    CurrPage.Update(false);
                    Message(AllRoutesOptimizedMsg);
                end;
            }
        }
    }
}
