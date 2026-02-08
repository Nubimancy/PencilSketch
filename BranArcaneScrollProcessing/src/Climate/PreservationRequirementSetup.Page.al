namespace Nubimancy.ArcaneScroll.Climate;

page 51001 "Preservation Requirement Setup"
{
    Caption = 'Preservation Requirement Setup';
    PageType = List;
    AboutTitle = 'About Preservation Requirements';
    AboutText = 'Configure preservation requirements for scroll items by climate zone. Define preservation types, compatibility, degradation rates, renewal thresholds, and material costs.';
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Preservation Requirement";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Climate Zone Code"; Rec."Climate Zone Code")
                {
                    ApplicationArea = All;
                }
                field("Preservation Type"; Rec."Preservation Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of preservation required.';
                }
                field("Is Compatible"; Rec."Is Compatible")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this item-climate combination is compatible.';
                }
                field("Degradation Rate Per Month"; Rec."Degradation Rate Per Month")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the monthly degradation rate in a compatible climate.';
                }
                field("Incompatible Degradation Rate"; Rec."Incompatible Degradation Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the monthly degradation rate in an incompatible climate.';
                }
                field("Renewal Threshold Pct"; Rec."Renewal Threshold Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the threshold for preservation renewal recommendations.';
                }
                field("Critical Threshold Pct"; Rec."Critical Threshold Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the threshold for critical preservation alerts.';
                }
                field("Material Cost Per Unit"; Rec."Material Cost Per Unit")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
