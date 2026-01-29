namespace Nubimancy.CaravanFestival.Integration;

page 52040 "Market Analyst Role Center"
{
    ApplicationArea = All;
    Caption = 'Market Analyst';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(TradeOpportunities; "Trade Opportunity List")
            {
                ApplicationArea = All;
                Caption = 'Trade Opportunities';
            }
        }
    }

    actions
    {
        area(Sections)
        {
            group(MarketAnalysis)
            {
                Caption = 'Market Analysis';

                action(MarketDashboard)
                {
                    ApplicationArea = All;
                    Caption = 'Market Analysis Dashboard';
                    ToolTip = 'View per-city demand and pricing analysis.';
                    RunObject = page "Market Analysis Dashboard";
                }
                action(SeasonalAnalysis)
                {
                    ApplicationArea = All;
                    Caption = 'Seasonal Demand Analysis';
                    ToolTip = 'View historical seasonal demand patterns.';
                    RunObject = page "Seasonal Demand Analysis";
                }
                action(CompetitiveIntel)
                {
                    ApplicationArea = All;
                    Caption = 'Competitive Intelligence';
                    ToolTip = 'View market competitor data.';
                    RunObject = page "Competitive Intelligence List";
                }
            }
            group(Opportunities)
            {
                Caption = 'Opportunities';

                action(TradeOpps)
                {
                    ApplicationArea = All;
                    Caption = 'Trade Opportunities';
                    ToolTip = 'Browse and manage trade opportunities.';
                    RunObject = page "Trade Opportunity List";
                }
            }
            group(RouteProfitability)
            {
                Caption = 'Profitability';

                action(ProfitabilityWorkspace)
                {
                    ApplicationArea = All;
                    Caption = 'Route Profitability';
                    ToolTip = 'View route profitability comparison.';
                    RunObject = page "Route Profitability Workspace";
                }
            }
            group(ComplianceGroup)
            {
                Caption = 'Compliance';

                action(ComplianceMonitor)
                {
                    ApplicationArea = All;
                    Caption = 'Cultural Compliance Monitor';
                    ToolTip = 'View compliance audit trail.';
                    RunObject = page "Cultural Compliance Monitor";
                }
            }
        }
    }
}
