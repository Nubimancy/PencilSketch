namespace Nubimancy.CaravanFestival.MarketAnalysis;

page 52001 "Market Analysis Card"
{
    ApplicationArea = All;
    Caption = 'Market Analysis Card';
    PageType = Card;
    AboutTitle = 'About Market Analysis Details';
    AboutText = 'View detailed market analysis for city and category combinations. Analyze demand scores, supply levels, pricing ranges, competitor counts, and market saturation for trade planning.';
    SourceTable = "City Market Analysis";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city for this market analysis.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category analyzed.';
                }
                field("Analysis Date"; Rec."Analysis Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of last analysis.';
                }
            }
            group(Demand)
            {
                Caption = 'Demand';

                field("Demand Level"; Rec."Demand Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current demand level.';
                }
                field("Demand Score"; Rec."Demand Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the demand score (0-100).';
                }
                field("Supply Level"; Rec."Supply Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current supply level.';
                }
                field("Total Sales Qty"; Rec."Total Sales Qty")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity sold.';
                }
                field("Total Sales Amount"; Rec."Total Sales Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total sales revenue.';
                }
            }
            group(Pricing)
            {
                Caption = 'Pricing';

                field("Average Price"; Rec."Average Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average price.';
                }
                field("Min Price"; Rec."Min Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum observed price.';
                }
                field("Max Price"; Rec."Max Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum observed price.';
                }
            }
            group(Competition)
            {
                Caption = 'Competition';

                field("Competitor Count"; Rec."Competitor Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of competitors.';
                }
                field("Market Saturation Pct"; Rec."Market Saturation Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated market saturation.';
                }
            }
            group(Period)
            {
                Caption = 'Period';

                field("Period Start Date"; Rec."Period Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start of the analysis period.';
                }
                field("Period End Date"; Rec."Period End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end of the analysis period.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
        }
    }
}
