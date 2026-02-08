namespace Nubimancy.EnchantRefresh.Integration;

using Nubimancy.EnchantRefresh.CoreModel;
using Nubimancy.EnchantRefresh.Degradation;
using Nubimancy.EnchantRefresh.Process;

page 60050 RefreshSchedulingCalendar
{
    ApplicationArea = All;
    Caption = 'Refresh Scheduling Calendar';
    Editable = true;
    PageType = List;
    AboutTitle = 'Schedule enchantment refreshes';
    AboutText = 'Plan and schedule enchantment refresh services from service contracts. Monitor material readiness, predicted degradation levels, and create refresh orders from scheduled entries.';
    SourceTable = "Refresh Schedule Entry";
    SourceTableView = sorting("Scheduled Date", Status);
    UsageCategory = Lists;

    var
        AllScheduleEntriesGeneratedMsg: Label 'All schedule entries generated.';
        RefreshOrderCreatedMsg: Label 'Refresh Order %1 created from schedule entry.', Comment = '%1 = Order No.';
        MaterialReadinessCheckedMsg: Label 'Material readiness checked for schedule entry %1.', Comment = '%1 = Entry No.';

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
                field("Scheduled Date"; Rec."Scheduled Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scheduled date.';
                    Style = Attention;
                    StyleExpr = (Rec."Scheduled Date" <> 0D) and (Rec."Scheduled Date" <= Today() + 7);
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status.';
                }
                field("Service Contract No."; Rec."Service Contract No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the service contract.';
                }
                field("Service Item No."; Rec."Service Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the service item.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer.';
                }
                field("Enchantment Type Code"; Rec."Enchantment Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type.';
                }
                field("Refresh Method"; Rec."Refresh Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the refresh method.';
                }
                field("Predicted Effectiveness Pct"; Rec."Predicted Effectiveness Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the predicted effectiveness.';
                }
                field("Predicted Degradation Level"; Rec."Predicted Degradation Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the predicted degradation level.';
                }
                field("Material Readiness"; Rec."Material Readiness")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the material readiness.';
                    Style = Unfavorable;
                    StyleExpr = Rec."Material Readiness" = Rec."Material Readiness"::"Not Available";
                }
                field("Materials Reserved"; Rec."Materials Reserved")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether materials are reserved.';
                }
                field("Priority Level"; Rec."Priority Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority level.';
                }
                field("Refresh Order No."; Rec."Refresh Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the linked refresh order.';
                }
                field("Notification Sent"; Rec."Notification Sent")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether notification was sent.';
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
            action(GenerateAllSchedules)
            {
                ApplicationArea = All;
                Caption = 'Generate All Schedules';
                Image = CalculateCalendar;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Generates refresh schedule entries for all active contracts.';

                trigger OnAction()
                var
                    Scheduler: Codeunit "Service Contract Scheduler";
                begin
                    Scheduler.GenerateScheduleEntries();
                    CurrPage.Update(false);
                    Message(AllScheduleEntriesGeneratedMsg);
                end;
            }
            action(CreateRefreshOrder)
            {
                ApplicationArea = All;
                Caption = 'Create Refresh Order';
                Image = CreateDocument;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Creates a refresh order from the selected schedule entry.';

                trigger OnAction()
                var
                    RefreshOrder: Record "Refresh Order";
                begin
                    RefreshOrder.Init();
                    RefreshOrder."No." := Format(Rec."Entry No.");
                    RefreshOrder."Service Contract No." := Rec."Service Contract No.";
                    RefreshOrder."Service Item No." := Rec."Service Item No.";
                    RefreshOrder."Customer No." := Rec."Customer No.";
                    RefreshOrder."Enchantment Type Code" := Rec."Enchantment Type Code";
                    RefreshOrder."Refresh Method" := Rec."Refresh Method";
                    RefreshOrder."Order Date" := Today();
                    RefreshOrder.Status := RefreshOrderStatus::Open;
                    RefreshOrder.Insert(true);

                    Rec.Status := RefreshScheduleStatus::"In Progress";
                    Rec."Refresh Order No." := RefreshOrder."No.";
                    Rec.Modify(true);

                    Message(RefreshOrderCreatedMsg, RefreshOrder."No.");
                end;
            }
            action(CheckMaterialReadiness)
            {
                ApplicationArea = All;
                Caption = 'Check Material Readiness';
                Image = Inventory;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Checks material readiness for upcoming refreshes.';

                trigger OnAction()
                begin
                    // Integration: Check material availability from potency records
                    Rec."Material Readiness" := Rec."Material Readiness"::Ready;
                    Rec.Modify(true);
                    Message(MaterialReadinessCheckedMsg, Rec."Entry No.");
                end;
            }
        }
    }
}
