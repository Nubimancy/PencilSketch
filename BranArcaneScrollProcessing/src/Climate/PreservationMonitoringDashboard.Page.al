namespace Nubimancy.ArcaneScroll.Climate;

page 51005 "Preservation Monitor Dashboard"
{
    Caption = 'Preservation Monitoring Dashboard';
    PageType = List;
    AboutTitle = 'About Preservation Monitoring';
    AboutText = 'Monitor scroll preservation effectiveness across locations with visual indicators for climate compatibility, effectiveness percentages, degradation rates, and renewal schedules.';
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Preservation Effectiveness";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item being tracked.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the storage location.';
                }
                field("Preservation Type"; Rec."Preservation Type")
                {
                    ApplicationArea = All;
                }
                field("Climate Zone Code"; Rec."Climate Zone Code")
                {
                    ApplicationArea = All;
                }
                field("Is Climate Compatible"; Rec."Is Climate Compatible")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the preservation is compatible with the climate.';
                    StyleExpr = CompatibilityStyle;
                }
                field("Spell Applied Date"; Rec."Spell Applied Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the preservation spell was applied.';
                }
                field("Initial Effectiveness Pct"; Rec."Initial Effectiveness Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the initial effectiveness.';
                }
                field("Current Effectiveness Pct"; Rec."Current Effectiveness Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current effectiveness percentage.';
                    StyleExpr = EffectivenessStyle;
                }
                field("Preservation Status"; Rec."Preservation Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current preservation status.';
                    StyleExpr = StatusStyle;
                }
                field("Degradation Rate Applied"; Rec."Degradation Rate Applied")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the monthly degradation rate being applied.';
                }
                field("Next Renewal Date"; Rec."Next Renewal Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated next renewal date.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity under preservation.';
                }
                field("Total Material Cost"; Rec."Total Material Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total preservation material cost.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RecalculateAll)
            {
                Caption = 'Recalculate All';
                ToolTip = 'Recalculate preservation effectiveness for all entries.';
                ApplicationArea = All;
                Image = Recalculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PreservationMgr: Codeunit "Preservation Manager";
                begin
                    PreservationMgr.CalculateAllEffectiveness();
                    CurrPage.Update(false);
                end;
            }
            action(CheckAlerts)
            {
                Caption = 'Check Preservation Alerts';
                ToolTip = 'Check for preservation alerts across all items and locations.';
                ApplicationArea = All;
                Image = Warning;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    PreservationMgr: Codeunit "Preservation Manager";
                begin
                    PreservationMgr.CheckPreservationAlerts();
                end;
            }
        }
    }

    var
        EffectivenessStyle: Text;
        StatusStyle: Text;
        CompatibilityStyle: Text;

    trigger OnAfterGetRecord()
    begin
        if Rec."Current Effectiveness Pct" >= 95 then
            EffectivenessStyle := 'Favorable'
        else
            if Rec."Current Effectiveness Pct" >= 80 then
                EffectivenessStyle := 'Ambiguous'
            else
                EffectivenessStyle := 'Unfavorable';

        case Rec."Preservation Status" of
            Rec."Preservation Status"::Full:
                StatusStyle := 'Favorable';
            Rec."Preservation Status"::Good:
                StatusStyle := 'Favorable';
            Rec."Preservation Status"::Degraded:
                StatusStyle := 'Ambiguous';
            Rec."Preservation Status"::Critical:
                StatusStyle := 'Unfavorable';
            Rec."Preservation Status"::Expired:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;

        if Rec."Is Climate Compatible" then
            CompatibilityStyle := 'Favorable'
        else
            CompatibilityStyle := 'Unfavorable';
    end;
}
