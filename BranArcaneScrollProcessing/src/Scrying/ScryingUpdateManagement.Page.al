namespace Nubimancy.ArcaneScroll.Scrying;

page 51002 "Scrying Update Management"
{
    Caption = 'Scrying Update Management';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Scrying Update Log";
    Editable = false;
    CardPageId = "Scrying Update Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number for this scrying update.';
                }
                field("Scrying Date"; Rec."Scrying Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the scrying was performed.';
                }
                field("Service Provider Code"; Rec."Service Provider Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the provider that performed the scrying.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location that was scried.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item that was scried.';
                }
                field("System Quantity"; Rec."System Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the system quantity before scrying.';
                }
                field("Scried Quantity"; Rec."Scried Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity detected by scrying.';
                }
                field(Discrepancy; Rec.Discrepancy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the discrepancy between system and scried quantities.';
                    StyleExpr = DiscrepancyStyle;
                }
                field("Accuracy Rating"; Rec."Accuracy Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the accuracy rating of the scrying provider.';
                    StyleExpr = AccuracyStyle;
                }
                field("Update Status"; Rec."Update Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the processing status of this scrying update.';
                }
                field("Adjustment Posted"; Rec."Adjustment Posted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the inventory adjustment has been posted.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ApproveUpdate)
            {
                Caption = 'Approve & Apply';
                ToolTip = 'Approve the scrying update and apply the inventory adjustment.';
                ApplicationArea = All;
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ScryingIntegration: Codeunit "Scrying Integration";
                begin
                    ScryingIntegration.ApproveAndApplyUpdate(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(RejectUpdate)
            {
                Caption = 'Reject';
                ToolTip = 'Reject the scrying update and discard the discrepancy.';
                ApplicationArea = All;
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ScryingIntegration: Codeunit "Scrying Integration";
                begin
                    ScryingIntegration.RejectUpdate(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(CheckOverdue)
            {
                Caption = 'Check Overdue Scryings';
                ToolTip = 'Check for overdue scrying updates from all providers.';
                ApplicationArea = All;
                Image = Reminder;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ScryingIntegration: Codeunit "Scrying Integration";
                begin
                    ScryingIntegration.CheckOverdueScryings();
                end;
            }
        }
    }

    var
        DiscrepancyStyle: Text;
        AccuracyStyle: Text;

    trigger OnAfterGetRecord()
    begin
        if Abs(Rec.Discrepancy) > 10 then
            DiscrepancyStyle := 'Unfavorable'
        else
            if Rec.Discrepancy <> 0 then
                DiscrepancyStyle := 'Ambiguous'
            else
                DiscrepancyStyle := 'Favorable';

        case Rec."Accuracy Rating" of
            Rec."Accuracy Rating"::High:
                AccuracyStyle := 'Favorable';
            Rec."Accuracy Rating"::Medium:
                AccuracyStyle := 'Ambiguous';
            Rec."Accuracy Rating"::Low:
                AccuracyStyle := 'Unfavorable';
            else
                AccuracyStyle := 'Standard';
        end;
    end;
}
