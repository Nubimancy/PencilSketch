namespace Nubimancy.AleQuality.Preservation;

using Nubimancy.AleQuality.BarrelTracking;

page 62043 "Preservation Monitor Console"
{
    ApplicationArea = All;
    Caption = 'Preservation Monitoring Console';
    PageType = List;
    AboutTitle = 'About Preservation Monitoring';
    AboutText = 'Monitor barrel preservation effectiveness with visual status indicators. Track enchantment types, preservation levels, measurement dates, and re-enchantment schedules for ale quality maintenance.';
    SourceTable = "Barrel Asset";
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "Barrel Lifecycle Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the barrel number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the barrel description.';
                }
                field("Current Preservation %"; Rec."Current Preservation %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current preservation effectiveness.';
                    StyleExpr = PreservationStyleExpr;
                }
                field("Current Preservation Level"; Rec."Current Preservation Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the preservation level.';
                }
                field("Barrel Status"; Rec."Barrel Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the barrel status.';
                }
                field("Current Location Code"; Rec."Current Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current location.';
                }
                field("Last Measurement Date"; Rec."Last Measurement Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the last measurement was taken.';
                }
                field("Next Re-enchantment Date"; Rec."Next Re-enchantment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next scheduled re-enchantment.';
                }
                field("Enchantment Type"; Rec."Enchantment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type.';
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

    trigger OnAfterGetRecord()
    begin
        if Rec."Current Preservation %" >= 80 then
            PreservationStyleExpr := 'Favorable'
        else if Rec."Current Preservation %" >= 50 then
            PreservationStyleExpr := 'Ambiguous'
        else
            PreservationStyleExpr := 'Unfavorable';
    end;

    var
        PreservationStyleExpr: Text;
}
