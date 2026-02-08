namespace Nubimancy.AleQuality.BarrelTracking;

page 62042 "Barrel Fleet Dashboard"
{
    ApplicationArea = All;
    Caption = 'Barrel Fleet Dashboard';
    PageType = List;
    AboutTitle = 'About Barrel Fleet Dashboard';
    AboutText = 'Monitor barrel fleet status with visual indicators for preservation levels, enchantment status, and total trips. Track re-enchantment schedules and barrel performance across all locations.';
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
                field("Barrel Status"; Rec."Barrel Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the barrel status.';
                    StyleExpr = StatusStyleExpr;
                }
                field("Current Location Code"; Rec."Current Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current location.';
                }
                field("Current Preservation %"; Rec."Current Preservation %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies preservation effectiveness.';
                    StyleExpr = PreservationStyleExpr;
                }
                field("Current Preservation Level"; Rec."Current Preservation Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the preservation level.';
                }
                field("Enchantment Type"; Rec."Enchantment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type.';
                }
                field("Next Re-enchantment Date"; Rec."Next Re-enchantment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next re-enchantment date.';
                }
                field("Total Trips"; Rec."Total Trips")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total trips completed.';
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

    trigger OnAfterGetRecord()
    begin
        UpdateStyleExpressions();
    end;

    var
        StatusStyleExpr: Text;
        PreservationStyleExpr: Text;

    local procedure UpdateStyleExpressions()
    begin
        case Rec."Barrel Status" of
            Rec."Barrel Status"::Retired:
                StatusStyleExpr := 'Subordinate';
            Rec."Barrel Status"::ForReenchantment:
                StatusStyleExpr := 'Attention';
            else
                StatusStyleExpr := 'Standard';
        end;

        if Rec."Current Preservation %" >= 80 then
            PreservationStyleExpr := 'Favorable'
        else if Rec."Current Preservation %" >= 50 then
            PreservationStyleExpr := 'Ambiguous'
        else
            PreservationStyleExpr := 'Unfavorable';
    end;
}
