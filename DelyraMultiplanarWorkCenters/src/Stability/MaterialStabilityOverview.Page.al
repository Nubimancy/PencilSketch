namespace Nubimancy.MultiPlanar.Stability;

using Nubimancy.MultiPlanar.Resources;

page 59006 "Material Stability Overview"
{
    Caption = 'Material Stability Overview';
    PageType = List;
    SourceTable = "Material Stability Record";
    ApplicationArea = All;
    UsageCategory = Lists;
    AboutTitle = 'Monitor material dimensional stability';
    AboutText = 'Track material stability ratings in dimensional work centers. Monitor aging rate factors, dimension days exposure, degradation detection, and quality impact from temporal acceleration on materials.';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the item.';
                    ApplicationArea = All;
                }
                field("Dimensional Work Center"; Rec."Dimensional Work Center")
                {
                    Caption = 'Dimensional Work Center';
                    ToolTip = 'Specifies the work center.';
                    ApplicationArea = All;
                }
                field("Stability Rating"; Rec."Stability Rating")
                {
                    Caption = 'Stability Rating';
                    ToolTip = 'Specifies the stability rating.';
                    ApplicationArea = All;
                }
                field("Dimension Days Exposed"; Rec."Dimension Days Exposed")
                {
                    Caption = 'Dimension Days Exposed';
                    ToolTip = 'Specifies days exposed in pocket dimension.';
                    ApplicationArea = All;
                }
                field("Real World Days Equivalent"; Rec."Real World Days Equivalent")
                {
                    Caption = 'Real World Days Equivalent';
                    ToolTip = 'Specifies real-world equivalent aging.';
                    ApplicationArea = All;
                }
                field("Aging Rate Factor"; Rec."Aging Rate Factor")
                {
                    Caption = 'Aging Rate Factor';
                    ToolTip = 'Specifies the aging rate factor.';
                    ApplicationArea = All;
                }
                field("Observation Date"; Rec."Observation Date")
                {
                    Caption = 'Observation Date';
                    ToolTip = 'Specifies the observation date.';
                    ApplicationArea = All;
                }
                field("Degradation Detected"; Rec."Degradation Detected")
                {
                    Caption = 'Degradation Detected';
                    ToolTip = 'Specifies whether degradation was detected.';
                    ApplicationArea = All;
                }
                field("Quality Impact"; Rec."Quality Impact")
                {
                    Caption = 'Quality Impact';
                    ToolTip = 'Specifies quality impact notes.';
                    ApplicationArea = All;
                }
                field("Substitute Item No."; Rec."Substitute Item No.")
                {
                    Caption = 'Substitute Item No.';
                    ToolTip = 'Specifies a recommended substitute.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
