namespace Nubimancy.AleQuality.AleType;

page 62045 "Ale Type Card"
{
    ApplicationArea = All;
    Caption = 'Ale Type Card';
    PageType = Card;
    AboutTitle = 'About Ale Type';
    AboutText = 'Manage ale type details including brewing style, preservation requirements, optimal serving temperature, shelf life, seasonal availability, and lunar cycle dependencies for quality management.';
    SourceTable = "Ale Type Profile";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                field("Ingredient Profile"; Rec."Ingredient Profile")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ingredient profile.';
                    MultiLine = true;
                }
            }
            group(Preservation)
            {
                Caption = 'Preservation';

                field("Required Enchantment Type"; Rec."Required Enchantment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the required enchantment type.';
                }
                field("Degradation Factor"; Rec."Degradation Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation factor.';
                }
                field("Optimal Delivery Window (Days)"; Rec."Optimal Delivery Window (Days)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the optimal delivery window.';
                }
                field("Max Shelf Life (Days)"; Rec."Max Shelf Life (Days)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum shelf life.';
                }
                field("Optimal Serving Temp (C)"; Rec."Optimal Serving Temp (C)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the optimal serving temperature.';
                }
            }
            group(Availability)
            {
                Caption = 'Availability';

                field("Seasonal Availability"; Rec."Seasonal Availability")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this ale is seasonal.';
                }
                field("Season Start Month"; Rec."Season Start Month")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start month of seasonal availability.';
                }
                field("Season End Month"; Rec."Season End Month")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end month of seasonal availability.';
                }
                field("Limited Edition"; Rec."Limited Edition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this is a limited edition.';
                }
            }
            group("Lunar Cycle")
            {
                Caption = 'Lunar Cycle';

                field("Lunar Cycle Dependent"; Rec."Lunar Cycle Dependent")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if quality depends on lunar cycle.';
                }
                field("Optimal Moon Phase"; Rec."Optimal Moon Phase")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the optimal moon phase for brewing.';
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
