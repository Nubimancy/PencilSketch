namespace Nubimancy.EnchantRefresh.Material;

using Nubimancy.EnchantRefresh.CoreModel;

page 60030 "Material Potency Dashboard"
{
    ApplicationArea = All;
    Caption = 'Material Potency Dashboard';
    Editable = false;
    PageType = List;
    AboutTitle = 'Track material potency status';
    AboutText = 'Monitor material potency levels, harvest dates, expiry dates, and dimensional stability for enchantment refresh materials. Track inventory availability and identify materials nearing expiry for timely use.';
    SourceTable = "Material Potency Record";
    SourceTableView = sorting("Potency Status", "Expiry Date");
    UsageCategory = Lists;

    var
        DailyPotencyCheckCompletedMsg: Label 'Daily potency check completed.';
        NoProvenanceRecordMsg: Label 'No provenance record linked to this material.';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the material item.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item description.';
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lot number.';
                }
                field("Potency Status"; Rec."Potency Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the potency status.';
                    Style = Unfavorable;
                    StyleExpr = Rec."Potency Status" = Rec."Potency Status"::NearExpiry;
                }
                field("Current Potency Pct"; Rec."Current Potency Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current potency percentage.';
                }
                field("Harvest Date"; Rec."Harvest Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the harvest date.';
                }
                field("Potency Date"; Rec."Potency Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the full potency date.';
                }
                field("Expiry Date"; Rec."Expiry Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expiry date.';
                    Style = Attention;
                    StyleExpr = (Rec."Expiry Date" <> 0D) and (Rec."Expiry Date" <= Today() + 7);
                }
                field("Dimensional Stability"; Rec."Dimensional Stability")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the dimensional stability.';
                }
                field("Quantity on Hand"; Rec."Quantity on Hand")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity on hand.';
                }
                field("Quantity Reserved"; Rec."Quantity Reserved")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity reserved.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the storage location.';
                }
                field("Substitution Item No."; Rec."Substitution Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the substitution item.';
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

    actions
    {
        area(Processing)
        {
            action(RunPotencyCheck)
            {
                ApplicationArea = All;
                Caption = 'Run Daily Potency Check';
                Image = CheckDuplicates;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Runs the daily potency check and updates all material statuses.';

                trigger OnAction()
                var
                    Monitor: Codeunit "Material Potency Monitor";
                begin
                    Monitor.RunDailyPotencyCheck();
                    CurrPage.Update(false);
                    Message(DailyPotencyCheckCompletedMsg);
                end;
            }
            action(ViewProvenance)
            {
                ApplicationArea = All;
                Caption = 'View Provenance';
                Image = Track;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Views the provenance record for the selected material.';

                trigger OnAction()
                var
                    Provenance: Record "Material Provenance";
                begin
                    if Rec."Provenance Entry No." <> 0 then begin
                        Provenance.Get(Rec."Provenance Entry No.");
                        Page.Run(0, Provenance);
                    end else
                        Message(NoProvenanceRecordMsg);
                end;
            }
        }
    }
}
