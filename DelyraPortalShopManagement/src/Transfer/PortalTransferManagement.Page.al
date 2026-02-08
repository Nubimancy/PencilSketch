namespace Nubimancy.PortalShop.Transfer;

using Nubimancy.PortalShop.Gateway;

page 61004 "Portal Transfer Management"
{
    Caption = 'Portal Transfer Management';
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Portal Transfer Order";
    AboutTitle = 'Execute portal gateway transfers';
    AboutText = 'Manage individual portal transfer orders through the gateway network. Schedule transfers, configure routing through connected gateways, calculate costs, and execute multi-leg transfers between shop locations.';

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
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    Caption = 'Description';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    Caption = 'Customer No.';
                    ApplicationArea = All;
                }
            }
            group(Routing)
            {
                Caption = 'Routing';
                field("Origin Location Code"; Rec."Origin Location Code")
                {
                    Caption = 'Origin Location Code';
                    ApplicationArea = All;
                }
                field("Destination Location Code"; Rec."Destination Location Code")
                {
                    Caption = 'Destination Location Code';
                    ApplicationArea = All;
                }
                field("Origin Gateway Code"; Rec."Origin Gateway Code")
                {
                    Caption = 'Origin Gateway Code';
                    ApplicationArea = All;
                }
                field("Destination Gateway Code"; Rec."Destination Gateway Code")
                {
                    Caption = 'Destination Gateway Code';
                    ApplicationArea = All;
                }
                field("Is Multi-Leg"; Rec."Is Multi-Leg")
                {
                    Caption = 'Is Multi-Leg';
                    ApplicationArea = All;
                }
            }
            group(ItemDetails)
            {
                Caption = 'Item Details';
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ApplicationArea = All;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ApplicationArea = All;
                }
                field("Quantity"; Rec."Quantity")
                {
                    Caption = 'Quantity';
                    ApplicationArea = All;
                }
            }
            group(Schedule)
            {
                Caption = 'Schedule';
                field("Requested Date"; Rec."Requested Date")
                {
                    Caption = 'Requested Date';
                    ApplicationArea = All;
                }
                field("Scheduled Date"; Rec."Scheduled Date")
                {
                    Caption = 'Scheduled Date';
                    ApplicationArea = All;
                }
                field("Scheduled Time"; Rec."Scheduled Time")
                {
                    Caption = 'Scheduled Time';
                    ApplicationArea = All;
                }
                field("Completed Date"; Rec."Completed Date")
                {
                    Caption = 'Completed Date';
                    ApplicationArea = All;
                }
            }
            group(CostDetails)
            {
                Caption = 'Cost';
                field("Transfer Cost"; Rec."Transfer Cost")
                {
                    Caption = 'Transfer Cost';
                    ApplicationArea = All;
                }
                field("Is Emergency"; Rec."Is Emergency")
                {
                    Caption = 'Is Emergency';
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
