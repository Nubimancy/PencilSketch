namespace Nubimancy.MultiPlanar.Foundation;

page 59002 "Temporal Anchor Monitor"
{
    Caption = 'Temporal Anchor Monitor';
    PageType = List;
    SourceTable = "Temporal Anchor Status";
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;
    AboutTitle = 'Monitor temporal anchor stability';
    AboutText = 'Track temporal anchor stability checks for dimensional work centers. Monitor drift detection, stability status, recalibration requirements, and safety check history to ensure secure pocket dimension operations.';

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
                field("Dimensional Work Center"; Rec."Dimensional Work Center")
                {
                    Caption = 'Dimensional Work Center';
                    ToolTip = 'Specifies the dimensional work center.';
                    ApplicationArea = All;
                }
                field("Check Date"; Rec."Check Date")
                {
                    Caption = 'Check Date';
                    ToolTip = 'Specifies the date of the check.';
                    ApplicationArea = All;
                }
                field("Check Time"; Rec."Check Time")
                {
                    Caption = 'Check Time';
                    ToolTip = 'Specifies the time of the check.';
                    ApplicationArea = All;
                }
                field("Anchor Stable"; Rec."Anchor Stable")
                {
                    Caption = 'Anchor Stable';
                    ToolTip = 'Specifies whether the anchor is stable.';
                    ApplicationArea = All;
                }
                field("Drift Detected"; Rec."Drift Detected")
                {
                    Caption = 'Drift Detected';
                    ToolTip = 'Specifies whether drift was detected.';
                    ApplicationArea = All;
                }
                field("Drift Magnitude"; Rec."Drift Magnitude")
                {
                    Caption = 'Drift Magnitude';
                    ToolTip = 'Specifies the drift magnitude.';
                    ApplicationArea = All;
                }
                field("Status After Check"; Rec."Status After Check")
                {
                    Caption = 'Status After Check';
                    ToolTip = 'Specifies the status assigned after the check.';
                    ApplicationArea = All;
                }
                field("Checked By"; Rec."Checked By")
                {
                    Caption = 'Checked By';
                    ToolTip = 'Specifies who performed the check.';
                    ApplicationArea = All;
                }
                field("Recalibration Required"; Rec."Recalibration Required")
                {
                    Caption = 'Recalibration Required';
                    ToolTip = 'Specifies whether recalibration is required.';
                    ApplicationArea = All;
                }
                field("Notes"; Rec.Notes)
                {
                    Caption = 'Notes';
                    ToolTip = 'Specifies notes about the check.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
