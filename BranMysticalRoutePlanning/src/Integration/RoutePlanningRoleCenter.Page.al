namespace Nubimancy.MysticalRoute.Integration;

/// <summary>
/// Role Center for the Mystical Logistics Coordinator.
/// Provides quick access to route planning, portal services, and tracking.
/// </summary>
page 50010 "Route Planning Role Center"
{
    ApplicationArea = All;
    Caption = 'Mystical Route Planning';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            group(Control1)
            {
                ShowCaption = false;

                part(RoutePlanningActivities; "Route Planning Activities")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Sections)
        {
            group(RoutePlanning)
            {
                Caption = 'Route Planning';
                Image = Route;

                action(RoutePlanningWorkspace)
                {
                    ApplicationArea = All;
                    Caption = 'Route Planning Workspace';
                    ToolTip = 'Plan and optimize multi-leg routes with difficulty visualization.';
                    RunObject = page "Route Planning Workspace";
                }
                action(GeographicChallengeSetup)
                {
                    ApplicationArea = All;
                    Caption = 'Geographic Challenge Setup';
                    ToolTip = 'Configure difficulty ratings and modifiers.';
                    RunObject = page "Geographic Challenge Setup";
                }
            }
            group(PortalServices)
            {
                Caption = 'Portal Services';
                Image = Shipment;

                action(PortalServiceList)
                {
                    ApplicationArea = All;
                    Caption = 'Portal Services';
                    ToolTip = 'Browse available portal services.';
                    RunObject = page "Portal Service List";
                }
                action(PortalReservationList)
                {
                    ApplicationArea = All;
                    Caption = 'Portal Reservations';
                    ToolTip = 'Manage portal bookings.';
                    RunObject = page "Portal Reservation List";
                }
            }
            group(Tracking)
            {
                Caption = 'Tracking';
                Image = Tracking;

                action(ShipmentTrackingPortal)
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Tracking';
                    ToolTip = 'Customer-facing shipment tracking view.';
                    RunObject = page "Shipment Tracking Portal";
                }
            }
        }
    }
}
