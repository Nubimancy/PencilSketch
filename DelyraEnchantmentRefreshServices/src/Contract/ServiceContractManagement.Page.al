namespace Nubimancy.EnchantRefresh.Contract;

using Nubimancy.EnchantRefresh.CoreModel;
using Nubimancy.EnchantRefresh.Degradation;

page 60040 "Service Contract Management"
{
    ApplicationArea = All;
    Caption = 'Service Contract Management';
    PageType = Card;
    AboutTitle = 'Manage enchantment service agreements';
    AboutText = 'Manage service contract details for enchantment refresh services, including refresh frequency, material inclusion, priority levels, and quality guarantees. Activate, renew, or suspend contracts and generate refresh schedules.';
    SourceTable = "Service Contract Header";

    var
        EnchantmentContractActivatedMsg: Label 'Enchantment contract activated for %1.', Comment = '%1 = Contract No.';
        ContractRenewedMsg: Label 'Contract %1 renewed.', Comment = '%1 = Contract No.';
        ContractSuspendedMsg: Label 'Contract %1 suspended.', Comment = '%1 = Contract No.';
        ScheduleEntriesGeneratedMsg: Label 'Schedule entries generated for contract %1.', Comment = '%1 = Contract No.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Contract No."; Rec."Contract No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the service contract number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract description.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract status.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date.';
                }
                field("Expiration Date"; Rec."Expiration Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expiration date.';
                }
            }
            group(EnchantmentServices)
            {
                Caption = 'Enchantment Services';

                field("Refresh Frequency (Days)"; Rec."Refresh Frequency (Days)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the refresh frequency in days.';
                }
                field("Material Inclusion"; Rec."Material Inclusion")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether materials are included.';
                }
                field("Enchant Priority Level"; Rec."Enchant Priority Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority level.';
                }
                field("Enchant Contract Status"; Rec."Enchant Contract Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment contract status.';
                }
                field("Quality Guarantee Level"; Rec."Quality Guarantee Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality guarantee level.';
                }
            }
            group(RefreshHistory)
            {
                Caption = 'Refresh History';

                field("Last Refresh Date"; Rec."Last Refresh Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the last refresh date.';
                }
                field("Next Scheduled Refresh"; Rec."Next Scheduled Refresh")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next scheduled refresh.';
                }
                field("Total Refreshes Completed"; Rec."Total Refreshes Completed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total refreshes completed.';
                }
                field("Renewal Reminder Date"; Rec."Renewal Reminder Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the renewal reminder date.';
                }
            }
            group(Profitability)
            {
                Caption = 'Profitability';

                field("Annual Amount"; Rec."Annual Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the annual contract amount.';
                }
                field("Amount per Period"; Rec."Amount per Period")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount per period.';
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
            action(ActivateContract)
            {
                ApplicationArea = All;
                Caption = 'Activate Enchantment Contract';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Activates the enchantment contract and begins scheduling.';

                trigger OnAction()
                begin
                    Rec."Enchant Contract Status" := "Enchant Contract Status"::Active;
                    if Rec."Refresh Frequency (Days)" > 0 then
                        Rec."Next Scheduled Refresh" := Today() + Rec."Refresh Frequency (Days)";
                    Rec.Modify(true);
                    Message(EnchantmentContractActivatedMsg, Rec."Contract No.");
                end;
            }
            action(RenewContract)
            {
                ApplicationArea = All;
                Caption = 'Renew Contract';
                Image = Recalculate;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Renews the enchantment contract with updated terms.';

                trigger OnAction()
                begin
                    Rec."Enchant Contract Status" := "Enchant Contract Status"::Renewed;
                    Rec.Modify(true);
                    Message(ContractRenewedMsg, Rec."Contract No.");
                end;
            }
            action(SuspendContract)
            {
                ApplicationArea = All;
                Caption = 'Suspend Contract';
                Image = Pause;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Suspends the enchantment contract.';

                trigger OnAction()
                begin
                    Rec."Enchant Contract Status" := "Enchant Contract Status"::Suspended;
                    Rec.Modify(true);
                    Message(ContractSuspendedMsg, Rec."Contract No.");
                end;
            }
            action(GenerateSchedule)
            {
                ApplicationArea = All;
                Caption = 'Generate Schedule';
                Image = CalculateCalendar;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Generates refresh schedule entries from contract terms.';

                trigger OnAction()
                var
                    Scheduler: Codeunit "Service Contract Scheduler";
                begin
                    Scheduler.GenerateEntriesForContract(Rec);
                    Message(ScheduleEntriesGeneratedMsg, Rec."Contract No.");
                end;
            }
            action(ViewRefreshSchedule)
            {
                ApplicationArea = All;
                Caption = 'View Refresh Schedule';
                Image = CalendarWorkcenter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Views the refresh schedule for this contract.';
                RunObject = page "Refresh Scheduling Calendar";
                RunPageLink = "Service Contract No." = field("Contract No.");
            }
        }
    }
}
