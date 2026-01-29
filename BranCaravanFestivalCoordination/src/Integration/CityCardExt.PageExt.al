namespace Nubimancy.CaravanFestival.Integration;

using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.CaravanFestival.MarketAnalysis;

pageextension 52041 "City Card Festival Ext" extends "City Card"
{
    layout
    {
        addafter(Trade)
        {
            group("Market Intelligence")
            {
                Caption = 'Market Intelligence';

                field("Market Analysis Date"; Rec."Market Analysis Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the last market analysis.';
                    Editable = false;
                }
                field("Dominant Demand Category"; Rec."Dominant Demand Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category with the highest demand.';
                    Editable = false;
                }
                field("Overall Demand Level"; Rec."Overall Demand Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overall market demand level.';
                    Editable = false;
                }
                field("Competitive Landscape"; Rec."Competitive Landscape")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the competitive landscape summary.';
                }
                field("Total Competitors"; Rec."Total Competitors")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of competitors.';
                }
                field("Market Attractiveness Score"; Rec."Market Attractiveness Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the market attractiveness score.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        addlast(processing)
        {
            action(RefreshMarketData)
            {
                ApplicationArea = All;
                Caption = 'Refresh Market Data';
                ToolTip = 'Recalculates market metadata for this city.';
                Image = Refresh;

                trigger OnAction()
                var
                    MarketEngine: Codeunit "Market Analysis Engine";
                begin
                    MarketEngine.UpdateCityMarketMetadata(Rec.Code);
                    CurrPage.Update(false);
                end;
            }
            action(ViewMarketAnalysis)
            {
                ApplicationArea = All;
                Caption = 'Market Analysis';
                ToolTip = 'View detailed market analysis for this city.';
                Image = AnalysisView;
                RunObject = page "Market Analysis Dashboard";
                RunPageLink = "City Code" = field(Code);
            }
        }
        addlast(Promoted)
        {
            actionref(RefreshMarketData_Promoted; RefreshMarketData)
            {
            }
            actionref(ViewMarketAnalysis_Promoted; ViewMarketAnalysis)
            {
            }
        }
    }
}
