namespace Nubimancy.ArcaneScroll.Climate;

page 51000 "Climate Zone Setup"
{
    Caption = 'Climate Zone Setup';
    PageType = List;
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
                    ToolTip = 'Specifies the unique code for the climate zone.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the climate zone.';
                }
                field("Climate Type"; Rec."Climate Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the climate classification for this zone.';
                }
                field("Base Temperature Min"; Rec."Base Temperature Min")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum base temperature for this climate zone.';
                }
                field("Base Temperature Max"; Rec."Base Temperature Max")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum base temperature for this climate zone.';
                }
                field("Humidity Level"; Rec."Humidity Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average humidity level percentage for this climate zone.';
                }
                field("Magical Interference"; Rec."Magical Interference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the magical interference level that affects preservation spells.';
                }
                field("Default Preservation Type"; Rec."Default Preservation Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default preservation type recommended for this climate zone.';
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
