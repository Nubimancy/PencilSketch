namespace Nubimancy.CaravanFestival.Opportunity;

using Nubimancy.CaravanFestival.MarketAnalysis;

page 52031 "Trade Opportunity Card"
{
    ApplicationArea = All;
    Caption = 'Trade Opportunity Card';
    PageType = Card;
    AboutTitle = 'About Trade Opportunity Details';
    AboutText = 'Evaluate trade opportunities with source and target cities, pricing differentials, estimated revenue and profit, demand levels, recommended routes, and actionable recommendations.';
    SourceTable = "Trade Opportunity";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the opportunity description.';
                }
                field("Opportunity Type"; Rec."Opportunity Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the opportunity type.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status.';
                }
            }
            group(Cities)
            {
                Caption = 'Cities';

                field("Source City Code"; Rec."Source City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source city.';
                }
                field("Target City Code"; Rec."Target City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target city.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category.';
                }
                field("Route Code"; Rec."Route Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the recommended route.';
                }
            }
            group(Pricing)
            {
                Caption = 'Pricing & Profitability';

                field("Source Price"; Rec."Source Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source price.';
                }
                field("Target Price"; Rec."Target Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target price.';
                }
                field("Price Differential Pct"; Rec."Price Differential Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the price differential percentage.';
                }
                field("Estimated Revenue"; Rec."Estimated Revenue")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies estimated revenue.';
                }
                field("Estimated Profit"; Rec."Estimated Profit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies estimated profit.';
                }
                field("Demand Level"; Rec."Demand Level")
                {
                    ApplicationArea = All;
                }
            }
            group(Timeline)
            {
                Caption = 'Timeline';

                field("Identified Date"; Rec."Identified Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when identified.';
                }
                field("Last Evaluated Date"; Rec."Last Evaluated Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when last evaluated.';
                }
            }
            group(Action)
            {
                Caption = 'Recommended Action';

                field("Recommended Action"; Rec."Recommended Action")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the recommended action.';
                    MultiLine = true;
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
