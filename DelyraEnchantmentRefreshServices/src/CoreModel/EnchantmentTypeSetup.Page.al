namespace Nubimancy.EnchantRefresh.CoreModel;

page 60000 "Enchantment Type Setup"
{
    ApplicationArea = All;
    Caption = 'Enchantment Type Setup';
    Editable = true;
    PageType = List;
    AboutTitle = 'Configure enchantment types';
    AboutText = 'Define enchantment types with decay rates, degradation thresholds, and refresh methods. Configure expected lifespans, material potency requirements, and optimal lunar alignment for each enchantment category.';
    SourceTable = "Enchantment Type";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of this enchantment type.';
                }
                field(Category; Rec.Category)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment category.';
                }
                field("Expected Lifespan (Days)"; Rec."Expected Lifespan (Days)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected lifespan in days.';
                }
                field("Decay Rate Formula"; Rec."Decay Rate Formula")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the decay rate formula.';
                }
                field("Decay Rate Pct"; Rec."Decay Rate Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the daily decay rate percentage.';
                }
                field("Default Refresh Method"; Rec."Default Refresh Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default refresh method.';
                }
                field("Critical Refresh Method"; Rec."Critical Refresh Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the refresh method for critical degradation.';
                }
                field("Requires Lunar Alignment"; Rec."Requires Lunar Alignment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether lunar alignment is required.';
                }
                field("Optimal Moon Phase"; Rec."Optimal Moon Phase")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the optimal moon phase for refresh.';
                }
                field("Full Threshold Pct"; Rec."Full Threshold Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Full degradation threshold percentage.';
                }
                field("Moderate Threshold Pct"; Rec."Moderate Threshold Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Moderate degradation threshold percentage.';
                }
                field("Low Threshold Pct"; Rec."Low Threshold Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Low degradation threshold percentage.';
                }
                field("Critical Threshold Pct"; Rec."Critical Threshold Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Critical degradation threshold percentage.';
                }
                field("Active Measurements"; Rec."Active Measurements")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of active degradation measurements.';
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
