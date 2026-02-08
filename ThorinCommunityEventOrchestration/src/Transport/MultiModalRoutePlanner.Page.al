namespace Nubimancy.CommunityEvent.Transport;

using Nubimancy.CommunityEvent.Transport;

page 64001 "Multi-Modal Route Planner"
{
    Caption = 'Multi-Modal Route Planner';
    PageType = Document;
    AboutTitle = 'About Multi-Modal Route Planner';
    AboutText = 'Design and optimize routes combining multiple transport modes for ale delivery. Plan segments, evaluate preservation forecasts, create backup routes, and adapt to weather conditions.';
    SourceTable = "Multi-Modal Route Plan";
    ApplicationArea = All;
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Route No."; Rec."Route No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route description.';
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
            group(RouteMetrics)
            {
                Caption = 'Route Metrics';
                field("Total Distance (Miles)"; Rec."Total Distance (Miles)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total distance.';
                }
                field("Total Duration (Days)"; Rec."Total Duration (Days)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total duration.';
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total cost.';
                }
                field("Preservation Forecast %"; Rec."Preservation Forecast %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the preservation forecast.';
                }
            }
            group(RouteStatus)
            {
                Caption = 'Route Status';
                field("Primary Route"; Rec."Primary Route")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this is the primary route.';
                }
                field("Backup Route"; Rec."Backup Route")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this is a backup route.';
                }
                field("Backup for Route No."; Rec."Backup for Route No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route this backs up.';
                }
                field("Weather Sensitive"; Rec."Weather Sensitive")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if weather affects this route.';
                }
                field("Current Weather Status"; Rec."Current Weather Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies current weather status.';
                }
            }
            part(Segments; "Route Plan Segment List")
            {
                Caption = 'Route Segments';
                ApplicationArea = All;
                SubPageLink = "Route No." = field("Route No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OptimizeRoute)
            {
                Caption = 'Optimize Route';
                ApplicationArea = All;
                ToolTip = 'Optimize the route using the route optimizer.';
                Image = Reconcile;

                trigger OnAction()
                var
                    RouteOptimizer: Codeunit "Multi-Modal Route Optimizer";
                begin
                    RouteOptimizer.OptimizeRoute(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(CreateBackupRoute)
            {
                Caption = 'Create Backup Route';
                ApplicationArea = All;
                ToolTip = 'Create a backup route for this primary route.';
                Image = Copy;

                trigger OnAction()
                var
                    RouteOptimizer: Codeunit "Multi-Modal Route Optimizer";
                begin
                    RouteOptimizer.CreateBackupRoute(Rec);
                end;
            }
        }
        area(Navigation)
        {
            action(ViewTransfers)
            {
                Caption = 'View Transfers Using This Route';
                ApplicationArea = All;
                ToolTip = 'View transfer orders using this route.';
                Image = TransferOrder;

                trigger OnAction()
                var
                    NavigateToTransfersMsg: Label 'Navigate to transfers using route: %1', Comment = '%1 = Route No.';
                begin
                    // Navigation to transfers would be implemented here
                    Message(NavigateToTransfersMsg, Rec."Route No.");
                end;
            }
        }
    }
}
