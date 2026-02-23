namespace Nubimancy.PortalShop.Contracts;

page 61013 PortalMaintenanceContractList
{
    Caption = 'Portal Maintenance Contract List';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = PortalMaintenanceContract;
    AboutTitle = 'Manage portal maintenance contracts';
    AboutText = 'Track maintenance contracts for portal gateways owned by Delyra, hero partners, guilds, municipalities, and private clients. Monitor contract status, renewal dates, service levels, and monthly fees for all third-party portal maintenance agreements.';

    layout
    {
        area(Content)
        {
            repeater(Contracts)
            {
                field("No."; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the contract number.';
                    ApplicationArea = All;
                }
                field(PortalOwnerType; Rec.PortalOwnerType)
                {
                    Caption = 'Owner Type';
                    ToolTip = 'Specifies the type of portal owner covered by this contract.';
                    ApplicationArea = All;
                }
                field(PortalOwnerCode; Rec.PortalOwnerCode)
                {
                    Caption = 'Owner Code';
                    ToolTip = 'Specifies the code identifying the portal owner.';
                    ApplicationArea = All;
                }
                field(PortalLocationCode; Rec.PortalLocationCode)
                {
                    Caption = 'Portal Location';
                    ToolTip = 'Specifies the location of the portal covered by this contract.';
                    ApplicationArea = All;
                }
                field(GatewayCode; Rec.GatewayCode)
                {
                    Caption = 'Gateway Code';
                    ToolTip = 'Specifies the portal gateway covered by this contract.';
                    ApplicationArea = All;
                }
                field(ContractType; Rec.ContractType)
                {
                    Caption = 'Contract Type';
                    ToolTip = 'Specifies the level of maintenance contract.';
                    ApplicationArea = All;
                }
                field(ServiceLevel; Rec.ServiceLevel)
                {
                    Caption = 'Service Level';
                    ToolTip = 'Specifies the service level agreement tier.';
                    ApplicationArea = All;
                }
                field(StartDate; Rec.StartDate)
                {
                    Caption = 'Start Date';
                    ToolTip = 'Specifies the contract start date.';
                    ApplicationArea = All;
                }
                field(RenewalDate; Rec.RenewalDate)
                {
                    Caption = 'Renewal Date';
                    ToolTip = 'Specifies the contract renewal date.';
                    ApplicationArea = All;
                    StyleExpr = RenewalStyle;
                }
                field(MonthlyFee; Rec.MonthlyFee)
                {
                    Caption = 'Monthly Fee';
                    ToolTip = 'Specifies the monthly maintenance fee.';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the contract status.';
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field(ContactName; Rec.ContactName)
                {
                    Caption = 'Contact Name';
                    ToolTip = 'Specifies the primary contact for this contract.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActivateContract)
            {
                Caption = 'Activate';
                ToolTip = 'Activates the selected maintenance contract.';
                ApplicationArea = All;
                Image = Approve;

                trigger OnAction()
                begin
                    Rec.Validate("Status", Rec.Status::Active);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(SuspendContract)
            {
                Caption = 'Suspend';
                ToolTip = 'Suspends the selected maintenance contract.';
                ApplicationArea = All;
                Image = Pause;

                trigger OnAction()
                begin
                    Rec.Validate("Status", Rec.Status::Suspended);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(RenewContract)
            {
                Caption = 'Renew';
                ToolTip = 'Renews the selected contract for an additional period.';
                ApplicationArea = All;
                Image = RefreshLines;

                trigger OnAction()
                begin
                    Rec.RenewalDate := CalcDate('<1Y>', Rec.RenewalDate);
                    Rec.Validate("Status", Rec.Status::Active);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                    Message(ContractRenewedLbl, Rec."No.", Rec.RenewalDate);
                end;
            }
            action(CancelContract)
            {
                Caption = 'Cancel Contract';
                ToolTip = 'Cancels the selected maintenance contract.';
                ApplicationArea = All;
                Image = Cancel;

                trigger OnAction()
                begin
                    if Confirm(ConfirmCancelLbl, false, Rec."No.") then begin
                        Rec.Validate("Status", Rec.Status::Cancelled);
                        Rec.Modify(true);
                        CurrPage.Update(false);
                    end;
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(ActivateContract_Promoted; ActivateContract)
                {
                }
                actionref(SuspendContract_Promoted; SuspendContract)
                {
                }
                actionref(RenewContract_Promoted; RenewContract)
                {
                }
                actionref(CancelContract_Promoted; CancelContract)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // Status styling
        case Rec.Status of
            Rec.Status::Active:
                StatusStyle := 'Favorable';
            Rec.Status::Suspended:
                StatusStyle := 'Ambiguous';
            Rec.Status::Expired, Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;

        // Renewal date warning: flag contracts expiring within 30 days
        if (Rec.RenewalDate <> 0D) and (Rec.RenewalDate <= CalcDate('<+30D>', Today())) and (Rec.Status = Rec.Status::Active) then
            RenewalStyle := 'Unfavorable'
        else
            RenewalStyle := 'Standard';
    end;

    var
        StatusStyle: Text;
        RenewalStyle: Text;
        ConfirmCancelLbl: Label 'Are you sure you want to cancel contract %1?', Comment = '%1 = Contract No.';
        ContractRenewedLbl: Label 'Contract %1 has been renewed. New renewal date: %2.', Comment = '%1 = Contract No., %2 = Renewal Date';
}
