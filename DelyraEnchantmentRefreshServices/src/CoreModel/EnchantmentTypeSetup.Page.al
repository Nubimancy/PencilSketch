namespace Nubimancy.EnchantRefresh.CoreModel;

page 60000 EnchantmentTypeSetup
{
    ApplicationArea = All;
    Caption = 'Enchantment Type Setup';
    Editable = true;
    PageType = List;
    AboutTitle = 'Configure enchantment types';
    AboutText = 'Define enchantment types with decay rates, degradation thresholds, and refresh methods. Configure expected lifespans, material potency requirements, and optimal lunar alignment for each enchantment category.';
    SourceTable = EnchantmentType;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec.Code)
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
                field("Expected Lifespan (Days)"; Rec.ExpectedLifespanDays)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected lifespan in days.';
                }
                field("Decay Rate Formula"; Rec.DecayRateFormula)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the decay rate formula.';
                }
                field("Decay Rate Pct"; Rec.DecayRatePct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the daily decay rate percentage.';
                }
                field("Default Refresh Method"; Rec.DefaultRefreshMethod)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default refresh method.';
                }
                field("Critical Refresh Method"; Rec.CriticalRefreshMethod)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the refresh method for critical degradation.';
                }
                field("Requires Lunar Alignment"; Rec.RequiresLunarAlignment)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether lunar alignment is required.';
                }
                field("Optimal Moon Phase"; Rec.OptimalMoonPhase)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the optimal moon phase for refresh.';
                }
                field("Full Threshold Pct"; Rec.FullThresholdPct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Full degradation threshold percentage.';
                }
                field("Moderate Threshold Pct"; Rec.ModerateThresholdPct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Moderate degradation threshold percentage.';
                }
                field("Low Threshold Pct"; Rec.LowThresholdPct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Low degradation threshold percentage.';
                }
                field("Critical Threshold Pct"; Rec.CriticalThresholdPct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Critical degradation threshold percentage.';
                }
                field("Active Measurements"; Rec.ActiveMeasurements)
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
