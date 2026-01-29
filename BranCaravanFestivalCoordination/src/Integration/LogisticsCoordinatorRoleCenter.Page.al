namespace Nubimancy.CaravanFestival.Integration;

page 52041 "Logistics Coordinator Role Center"
{
    ApplicationArea = All;
    Caption = 'Logistics Coordinator';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(RouteProfitability; "Route Profitability Workspace")
            {
                ApplicationArea = All;
                Caption = 'Route Profitability';
            }
        }
    }

    actions
    {
        area(Sections)
        {
            group(Logistics)
            {
                Caption = 'Logistics';

                action(ProfitabilityWorkspace)
                {
                    ApplicationArea = All;
                    Caption = 'Route Profitability';
                    ToolTip = 'View and compare route profitability.';
                    RunObject = page "Route Profitability Workspace";
                }
                action(ComplianceMonitor)
                {
                    ApplicationArea = All;
                    Caption = 'Cultural Compliance Monitor';
                    ToolTip = 'View compliance audit trail.';
                    RunObject = page "Cultural Compliance Monitor";
                }
            }
            group(MarketData)
            {
                Caption = 'Market Data';

                action(MarketDashboard)
                {
                    ApplicationArea = All;
                    Caption = 'Market Analysis Dashboard';
                    ToolTip = 'View per-city demand and pricing.';
                    RunObject = page "Market Analysis Dashboard";
                }
                action(TradeOpps)
                {
                    ApplicationArea = All;
                    Caption = 'Trade Opportunities';
                    ToolTip = 'Browse trade opportunities.';
                    RunObject = page "Trade Opportunity List";
                }
            }
        }
    }
}
