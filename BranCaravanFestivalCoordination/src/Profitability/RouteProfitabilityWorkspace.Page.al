namespace Nubimancy.CaravanFestival.Profitability;

page 52020 "Route Profitability Workspace"
{
    ApplicationArea = All;
    Caption = 'Route Profitability Workspace';
    PageType = List;
    AboutTitle = 'About Route Profitability';
    AboutText = 'Analyze route profitability with revenue, costs, profit margins, trend directions, and cost breakdowns. Compare portal routes vs traditional routes for optimal caravan planning.';
    SourceTable = "Route Profitability";
    UsageCategory = Lists;
    Editable = false;
    SourceTableView = sorting("Route Code", "Period Start Date") order(descending);

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Route Code"; Rec."Route Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route.';
                }
                field(Revenue; Rec.Revenue)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total revenue.';
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total cost.';
                }
                field(Profit; Rec.Profit)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the calculated profit.';
                    StyleExpr = ProfitStyleTxt;
                }
                field("Profitability Pct"; Rec."Profitability Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the profitability percentage.';
                    StyleExpr = ProfitStyleTxt;
                }
                field("Trend Direction"; Rec."Trend Direction")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the profitability trend.';
                    StyleExpr = TrendStyleTxt;
                }
                field("Is Portal Route"; Rec."Is Portal Route")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this uses portal transport.';
                }
                field("Period Start Date"; Rec."Period Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the period start.';
                }
                field("Period End Date"; Rec."Period End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the period end.';
                }
                field("Calculation Date"; Rec."Calculation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when calculated.';
                }
            }
        }
        area(FactBoxes)
        {
            part(CostBreakdown; "Route Cost Component Subpage")
            {
                ApplicationArea = All;
                Caption = 'Cost Breakdown';
                SubPageLink = "Route Profitability Entry No." = field("Entry No.");
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ViewCostBreakdown)
            {
                ApplicationArea = All;
                Caption = 'Cost Breakdown';
                ToolTip = 'View the detailed cost breakdown for this route.';
                Image = CostAccountingDimensions;
                RunObject = page "Route Cost Component Subpage";
                RunPageLink = "Route Profitability Entry No." = field("Entry No.");
            }
        }
        area(Promoted)
        {
            actionref(ViewCostBreakdown_Promoted; ViewCostBreakdown)
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStyles();
    end;

    var
        ProfitStyleTxt: Text;
        TrendStyleTxt: Text;

    local procedure SetStyles()
    begin
        if Rec.Profit > 0 then
            ProfitStyleTxt := 'Favorable'
        else
            if Rec.Profit < 0 then
                ProfitStyleTxt := 'Unfavorable'
            else
                ProfitStyleTxt := 'Standard';

        case Rec."Trend Direction" of
            Rec."Trend Direction"::Improving:
                TrendStyleTxt := 'Favorable';
            Rec."Trend Direction"::Declining:
                TrendStyleTxt := 'Unfavorable';
            else
                TrendStyleTxt := 'Standard';
        end;
    end;
}
