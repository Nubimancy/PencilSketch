namespace Nubimancy.PortalShop.Optimization;

page 61007 "Location Demand Analytics"
{
    Caption = 'Location Demand Analytics';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    SourceTable = "Location Demand Profile";
    Editable = false;
    AboutTitle = 'Analyze shop location demand';
    AboutText = 'Analyze demand patterns across shop locations by item category. Monitor sales trends, cultural preferences, and generate inventory rebalancing recommendations for portal gateway transfers.';

    layout
    {
        area(Content)
        {
            repeater(DemandProfiles)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                    ToolTip = 'Specifies the entry number.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ApplicationArea = All;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Caption = 'Item Category Code';
                    ToolTip = 'Specifies the item category.';
                    ApplicationArea = All;
                }
                field("Period Start Date"; Rec."Period Start Date")
                {
                    Caption = 'Period Start Date';
                    ToolTip = 'Specifies the analysis period start.';
                    ApplicationArea = All;
                }
                field("Period End Date"; Rec."Period End Date")
                {
                    Caption = 'Period End Date';
                    ToolTip = 'Specifies the analysis period end.';
                    ApplicationArea = All;
                }
                field("Total Sales Qty"; Rec."Total Sales Qty")
                {
                    Caption = 'Total Sales Qty';
                    ToolTip = 'Specifies the total quantity sold.';
                    ApplicationArea = All;
                }
                field("Total Sales Amount"; Rec."Total Sales Amount")
                {
                    Caption = 'Total Sales Amount';
                    ToolTip = 'Specifies the total sales amount.';
                    ApplicationArea = All;
                }
                field("Demand Trend Pct"; Rec."Demand Trend Pct")
                {
                    Caption = 'Demand Trend %';
                    ToolTip = 'Specifies the demand trend percentage.';
                    ApplicationArea = All;
                    StyleExpr = TrendStyle;
                }
                field("Cultural Preference Score"; Rec."Cultural Preference Score")
                {
                    Caption = 'Cultural Preference Score';
                    ToolTip = 'Specifies the cultural preference score.';
                    ApplicationArea = All;
                }
                field("Rebalance Recommended"; Rec."Rebalance Recommended")
                {
                    Caption = 'Rebalance Recommended';
                    ToolTip = 'Specifies whether rebalancing is recommended.';
                    ApplicationArea = All;
                }
                field("Recommended Qty Adjustment"; Rec."Recommended Qty Adjustment")
                {
                    Caption = 'Recommended Qty Adjustment';
                    ToolTip = 'Specifies the recommended quantity adjustment.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RunAnalysis)
            {
                Caption = 'Run Demand Analysis';
                ToolTip = 'Runs the demand analysis for all locations.';
                ApplicationArea = All;
                Image = AnalysisView;

                trigger OnAction()
                var
                    DemandAnalyzer: Codeunit "Location Demand Analyzer";
                begin
                    DemandAnalyzer.GenerateRebalancingRecommendations();
                    CurrPage.Update(false);
                    Message(AnalysisCompleteLbl);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(RunAnalysis_Promoted; RunAnalysis)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."Demand Trend Pct" > 10 then
            TrendStyle := 'Favorable'
        else
            if Rec."Demand Trend Pct" < -10 then
                TrendStyle := 'Unfavorable'
            else
                TrendStyle := 'Standard';
    end;

    var
        TrendStyle: Text;
        AnalysisCompleteLbl: Label 'Demand analysis and rebalancing recommendations have been generated.';
}
