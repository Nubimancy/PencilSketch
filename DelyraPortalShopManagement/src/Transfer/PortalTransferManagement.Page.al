namespace Nubimancy.PortalShop.Transfer;

using Nubimancy.PortalShop.Gateway;

page 61004 "Portal Transfer Management"
{
    Caption = 'Portal Transfer Management';
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Portal Transfer Order";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the unique number for this portal transfer order.';
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description for this transfer order.';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the current status of the transfer order.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    Caption = 'Customer No.';
                    ToolTip = 'Specifies the customer associated with this transfer.';
                    ApplicationArea = All;
                }
            }
            group(Routing)
            {
                Caption = 'Routing';
                field("Origin Location Code"; Rec."Origin Location Code")
                {
                    Caption = 'Origin Location Code';
                    ToolTip = 'Specifies the location where the item is being transferred from.';
                    ApplicationArea = All;
                }
                field("Destination Location Code"; Rec."Destination Location Code")
                {
                    Caption = 'Destination Location Code';
                    ToolTip = 'Specifies the location where the item is being transferred to.';
                    ApplicationArea = All;
                }
                field("Origin Gateway Code"; Rec."Origin Gateway Code")
                {
                    Caption = 'Origin Gateway Code';
                    ToolTip = 'Specifies the portal gateway at the origin location.';
                    ApplicationArea = All;
                }
                field("Destination Gateway Code"; Rec."Destination Gateway Code")
                {
                    Caption = 'Destination Gateway Code';
                    ToolTip = 'Specifies the portal gateway at the destination location.';
                    ApplicationArea = All;
                }
                field("Is Multi-Leg"; Rec."Is Multi-Leg")
                {
                    Caption = 'Is Multi-Leg';
                    ToolTip = 'Specifies whether this transfer requires multiple gateway hops.';
                    ApplicationArea = All;
                }
            }
            group(ItemDetails)
            {
                Caption = 'Item Details';
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the item being transferred.';
                    ApplicationArea = All;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item being transferred.';
                    ApplicationArea = All;
                }
                field("Quantity"; Rec."Quantity")
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity to transfer.';
                    ApplicationArea = All;
                }
            }
            group(Schedule)
            {
                Caption = 'Schedule';
                field("Requested Date"; Rec."Requested Date")
                {
                    Caption = 'Requested Date';
                    ToolTip = 'Specifies the date the transfer was requested.';
                    ApplicationArea = All;
                }
                field("Scheduled Date"; Rec."Scheduled Date")
                {
                    Caption = 'Scheduled Date';
                    ToolTip = 'Specifies the date the transfer is scheduled.';
                    ApplicationArea = All;
                }
                field("Scheduled Time"; Rec."Scheduled Time")
                {
                    Caption = 'Scheduled Time';
                    ToolTip = 'Specifies the time the transfer is scheduled.';
                    ApplicationArea = All;
                }
                field("Completed Date"; Rec."Completed Date")
                {
                    Caption = 'Completed Date';
                    ToolTip = 'Specifies the date the transfer was completed.';
                    ApplicationArea = All;
                }
            }
            group(CostDetails)
            {
                Caption = 'Cost';
                field("Transfer Cost"; Rec."Transfer Cost")
                {
                    Caption = 'Transfer Cost';
                    ToolTip = 'Specifies the calculated cost for this portal transfer.';
                    ApplicationArea = All;
                }
                field("Is Emergency"; Rec."Is Emergency")
                {
                    Caption = 'Is Emergency';
                    ToolTip = 'Specifies whether this is an emergency transfer with premium cost.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ScheduleTransfer)
            {
                Caption = 'Schedule Transfer';
                ToolTip = 'Schedules the transfer for execution.';
                ApplicationArea = All;
                Image = Planning;

                trigger OnAction()
                var
                    TransferProcessor: Codeunit "Portal Transfer Processor";
                begin
                    TransferProcessor.ScheduleTransfer(Rec."No.", Today(), Time());
                    CurrPage.Update(false);
                end;
            }
            action(ExecuteTransfer)
            {
                Caption = 'Execute Transfer';
                ToolTip = 'Executes the scheduled transfer through the portal gateway.';
                ApplicationArea = All;
                Image = Start;

                trigger OnAction()
                var
                    TransferProcessor: Codeunit "Portal Transfer Processor";
                begin
                    TransferProcessor.ExecuteTransfer(Rec."No.");
                    CurrPage.Update(false);
                end;
            }
            action(CompleteTransfer)
            {
                Caption = 'Complete Transfer';
                ToolTip = 'Marks the transfer as completed.';
                ApplicationArea = All;
                Image = Completed;

                trigger OnAction()
                var
                    TransferProcessor: Codeunit "Portal Transfer Processor";
                begin
                    TransferProcessor.CompleteTransfer(Rec."No.");
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(ScheduleTransfer_Promoted; ScheduleTransfer)
                {
                }
                actionref(ExecuteTransfer_Promoted; ExecuteTransfer)
                {
                }
                actionref(CompleteTransfer_Promoted; CompleteTransfer)
                {
                }
            }
        }
    }
}
