namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;

page 64030 "Cross-Hero Logistics Dashboard"
{
    Caption = 'Cross-Hero Logistics Dashboard';
    PageType = Card;
    AboutTitle = 'About Cross-Hero Logistics';
    AboutText = 'Monitor shared convoy operations between Thorin and Bran businesses. View active convoys, cost savings, shared routes, cost allocations, and guild collaboration for efficient cross-hero logistics.';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    SourceTable = "Shared Convoy Schedule";
    SourceTableView = where(Status = filter(Confirmed | InTransit));

    layout
    {
        area(Content)
        {
            group(Summary)
            {
                Caption = 'Summary';
                field(ActiveConvoys; ActiveConvoysCount)
                {
                    ApplicationArea = All;
                    Caption = 'Active Convoys';
                    ToolTip = 'Number of active shared convoys.';
                    Editable = false;
                }
                field(TotalCostSavings; TotalSavings)
                {
                    ApplicationArea = All;
                    Caption = 'Total Cost Savings';
                    ToolTip = 'Total cost savings from shared logistics.';
                    Editable = false;
                }
            }
            group(SharedRoutes)
            {
                Caption = 'Shared Routes';
                part(ConvoyList; "Shared Convoy Schedule List")
                {
                    ApplicationArea = All;
                }
            }
            group(CostAllocations)
            {
                Caption = 'Cost Allocations';
                part(CostList; "Shared Cost Allocation List")
                {
                    ApplicationArea = All;
                }
            }
            group(GuildCollaboration)
            {
                Caption = 'Guild Collaboration';
                part(GuildList; "Cross-Guild Assignment List")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RefreshDashboard)
            {
                Caption = 'Refresh Dashboard';
                ApplicationArea = All;
                ToolTip = 'Refresh dashboard data.';
                Image = Refresh;

                trigger OnAction()
                begin
                    CalculateDashboardMetrics();
                    CurrPage.Update(false);
                end;
            }
            action(ProposeNewConvoy)
            {
                Caption = 'Propose New Convoy';
                ApplicationArea = All;
                ToolTip = 'Propose a new shared convoy.';
                Image = Suggest;

                trigger OnAction()
                var
                    ConvoyEngine: Codeunit "Convoy Coordination Engine";
                begin
                    ConvoyEngine.ProposeNewConvoy();
                end;
            }
        }
        area(Navigation)
        {
            action(ViewWarehouseUtilization)
            {
                Caption = 'Warehouse Utilization';
                ApplicationArea = All;
                ToolTip = 'View shared warehouse utilization.';
                Image = Warehouse;

                trigger OnAction()
                var
                    WarehouseUtilizationMsg: Label 'Warehouse utilization reporting.';
                begin
                    Message(WarehouseUtilizationMsg);
                end;
            }
        }
    }

    var
        ActiveConvoysCount: Integer;
        TotalSavings: Decimal;

    trigger OnOpenPage()
    begin
        CalculateDashboardMetrics();
    end;

    local procedure CalculateDashboardMetrics()
    var
        Convoy: Record "Shared Convoy Schedule";
    begin
        ActiveConvoysCount := 0;
        TotalSavings := 0;

        Convoy.SetFilter(Status, '%1|%2', Convoy.Status::Confirmed, Convoy.Status::InTransit);
        ActiveConvoysCount := Convoy.Count();

        // Calculate savings (simplified)
        Convoy.SetLoadFields("Total Convoy Cost");
        if Convoy.FindSet() then
            repeat
                TotalSavings += (Convoy."Total Convoy Cost" * 0.15); // Assume 15% savings
            until Convoy.Next() = 0;
    end;
}
