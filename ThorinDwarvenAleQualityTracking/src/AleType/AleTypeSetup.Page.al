namespace Nubimancy.AleQuality.AleType;

page 62044 "Ale Type Setup"
{
    ApplicationArea = All;
    Caption = 'Ale Type Setup';
    PageType = List;
    AboutTitle = 'About Ale Type Setup';
    AboutText = 'Configure ale type profiles with brewing styles, preservation requirements, optimal delivery windows, degradation factors, and seasonal availability for quality tracking across Thorin ale operations.';
    SourceTable = "Ale Type Profile";
    UsageCategory = Administration;
    CardPageId = "Ale Type Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ale type code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ale type description.';
                }
                field("Ale Category"; Rec."Ale Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ale category.';
                }
                field("Brewing Style"; Rec."Brewing Style")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the brewing style.';
                }
                field("Optimal Delivery Window (Days)"; Rec."Optimal Delivery Window (Days)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the optimal delivery window.';
                }
                field("Degradation Factor"; Rec."Degradation Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation rate factor.';
                }
                field("Seasonal Availability"; Rec."Seasonal Availability")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this ale is seasonal.';
                }
                field("Limited Edition"; Rec."Limited Edition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this ale is limited edition.';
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
