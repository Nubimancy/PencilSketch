namespace Nubimancy.ArcaneScroll.Climate;

page 51000 "Climate Zone Setup"
{
    Caption = 'Climate Zone Setup';
    PageType = List;
    AboutTitle = 'About Climate Zones';
    AboutText = 'Configure climate zones with temperature ranges, humidity levels, magical interference, default preservation types, and degradation rate modifiers for scroll preservation management.';
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Climate Zone";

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
                }
                field("Climate Type"; Rec."Climate Type")
                {
                    ApplicationArea = All;
                }
                field("Base Temperature Min"; Rec."Base Temperature Min")
                {
                    ApplicationArea = All;
                }
                field("Base Temperature Max"; Rec."Base Temperature Max")
                {
                    ApplicationArea = All;
                }
                field("Humidity Level"; Rec."Humidity Level")
                {
                    ApplicationArea = All;
                }
                field("Magical Interference"; Rec."Magical Interference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the magical interference level that affects preservation spells.';
                }
                field("Default Preservation Type"; Rec."Default Preservation Type")
                {
                    ApplicationArea = All;
                }
                field("Degradation Rate Modifier"; Rec."Degradation Rate Modifier")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the modifier applied to preservation degradation rates.';
                }
            }
        }
    }
}
