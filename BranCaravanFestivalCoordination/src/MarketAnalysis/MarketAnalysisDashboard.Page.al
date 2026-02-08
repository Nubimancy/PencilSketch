namespace Nubimancy.CaravanFestival.MarketAnalysis;

page 52000 "Market Analysis Dashboard"
{
    ApplicationArea = All;
    Caption = 'Market Analysis Dashboard';
    PageType = List;
    AboutTitle = 'About Market Analysis';
    AboutText = 'Analyze market conditions across cities with demand levels, pricing trends, competitor counts, market saturation, and supply levels for festival trade opportunities.';
    SourceTable = "City Market Analysis";
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "Market Analysis Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city for this market analysis.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category analyzed.';
                }
                field("Demand Level"; Rec."Demand Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current demand level.';
                    StyleExpr = DemandStyleTxt;
                }
                field("Demand Score"; Rec."Demand Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the demand score (0-100).';
                }
                field("Average Price"; Rec."Average Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average price.';
                }
                field("Competitor Count"; Rec."Competitor Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of competitors.';
                }
                field("Market Saturation Pct"; Rec."Market Saturation Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies market saturation percentage.';
                }
                field("Supply Level"; Rec."Supply Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current supply level.';
                }
                field("Analysis Date"; Rec."Analysis Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of last analysis.';
                }
            }
        }
        area(FactBoxes)
        {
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
            action(RefreshAnalysis)
            {
                ApplicationArea = All;
                Caption = 'Refresh Analysis';
                ToolTip = 'Recalculates market analysis for the selected city and category.';
                Image = Refresh;

                trigger OnAction()
                var
                    MarketEngine: Codeunit "Market Analysis Engine";
                begin
                    MarketEngine.AnalyzeCityMarket(Rec."City Code", Rec."Item Category Code");
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            actionref(RefreshAnalysis_Promoted; RefreshAnalysis)
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetDemandStyle();
    end;

    var
        DemandStyleTxt: Text;

    local procedure SetDemandStyle()
    begin
        case Rec."Demand Level" of
            "Market Demand Level"::High:
                DemandStyleTxt := 'Favorable';
            "Market Demand Level"::Medium:
                DemandStyleTxt := 'Ambiguous';
            "Market Demand Level"::Low:
                DemandStyleTxt := 'Attention';
            "Market Demand Level"::"Very Low":
                DemandStyleTxt := 'Unfavorable';
            else
                DemandStyleTxt := 'Standard';
        end;
    end;
}
