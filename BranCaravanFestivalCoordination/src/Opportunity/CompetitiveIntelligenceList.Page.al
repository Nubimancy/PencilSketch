namespace Nubimancy.CaravanFestival.Opportunity;

page 52032 "Competitive Intelligence List"
{
    ApplicationArea = All;
    Caption = 'Competitive Intelligence';
    PageType = List;
    AboutTitle = 'About Competitive Intelligence';
    AboutText = 'Track competitor information by city and category with market share estimates, price levels, strengths, weaknesses, and activity status for competitive trade analysis.';
    SourceTable = "Competitive Intelligence";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                }
                field("Competitor Name"; Rec."Competitor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the competitor name.';
                }
                field("Estimated Market Share Pct"; Rec."Estimated Market Share Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the competitor market share.';
                }
                field("Our Market Share Pct"; Rec."Our Market Share Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies our market share.';
                }
                field("Competitor Price Level"; Rec."Competitor Price Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the competitor price level.';
                }
                field(Strength; Rec.Strength)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies competitor strengths.';
                }
                field(Weakness; Rec.Weakness)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies competitor weaknesses.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the competitor is active.';
                }
                field("Last Updated"; Rec."Last Updated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when last updated.';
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
