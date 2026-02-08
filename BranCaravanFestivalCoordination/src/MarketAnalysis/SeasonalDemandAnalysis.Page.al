namespace Nubimancy.CaravanFestival.MarketAnalysis;

page 52002 "Seasonal Demand Analysis"
{
    ApplicationArea = All;
    Caption = 'Seasonal Demand Analysis';
    PageType = List;
    AboutTitle = 'About Seasonal Demand Patterns';
    AboutText = 'Analyze seasonal demand patterns by city and category with sales quantities, seasonal indices, forecast quantities, peak season indicators, and pattern confidence for festival planning.';
    SourceTable = "Seasonal Demand Pattern";
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category.';
                }
                field(Year; Rec.Year)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the year.';
                }
                field(Quarter; Rec.Quarter)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quarter.';
                }
                field(Month; Rec.Month)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the month.';
                }
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total sales quantity.';
                }
                field("Sales Amount"; Rec."Sales Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total sales amount.';
                }
                field("Demand Level"; Rec."Demand Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the demand level for this period.';
                }
                field("Seasonal Index"; Rec."Seasonal Index")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the seasonal index (1.0 = average).';
                }
                field("Forecast Quantity"; Rec."Forecast Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the forecasted quantity.';
                }
                field("Is Peak Season"; Rec."Is Peak Season")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is a peak season.';
                }
                field("Pattern Confidence Pct"; Rec."Pattern Confidence Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies pattern confidence percentage.';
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
}
