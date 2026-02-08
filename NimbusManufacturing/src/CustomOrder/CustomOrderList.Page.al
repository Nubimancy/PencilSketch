namespace Nubimancy.Manufacturing.CustomOrder;

page 83040 CustomOrderList
{
    Caption = 'Custom Orders';
    PageType = List;
    AboutTitle = 'About Custom Orders';
    AboutText = 'View and manage custom orders. Use filters to find orders by customer, status, approval status, or delivery date. Submit orders for approval and create production orders. Drill down for details.';
    SourceTable = "Custom Order";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Custom Order Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Orders)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                }
                field("Order Status"; Rec."Order Status")
                {
                    ApplicationArea = All;
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                }
                field("Requested Delivery Date"; Rec."Requested Delivery Date")
                {
                    ApplicationArea = All;
                }
                field("Quoted Price"; Rec."Quoted Price")
                {
                    ApplicationArea = All;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    ApplicationArea = All;
                }
                field("Deposit Received"; Rec."Deposit Received")
                {
                    ApplicationArea = All;
                }
                field("Production Order No."; Rec."Production Order No.")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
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
            action(SubmitForApproval)
            {
                ApplicationArea = All;
                Caption = 'Submit for Approval';
                ToolTip = 'Submit this custom order for approval.';
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    CustomOrderProcessor: Codeunit "Custom Order Processor";
                begin
                    CustomOrderProcessor.SubmitForApproval(Rec);
                end;
            }
            action(Approve)
            {
                ApplicationArea = All;
                Caption = 'Approve Order';
                ToolTip = 'Approve this custom order.';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    CustomOrderProcessor: Codeunit "Custom Order Processor";
                begin
                    CustomOrderProcessor.ApproveOrder(Rec);
                end;
            }
            action(CreateProductionOrder)
            {
                ApplicationArea = All;
                Caption = 'Create Production Order';
                ToolTip = 'Create a production order for this custom order.';
                Image = NewOrder;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    CustomOrderProcessor: Codeunit "Custom Order Processor";
                begin
                    CustomOrderProcessor.CreateProductionOrder(Rec."No.");
                end;
            }
            action(CalculateDeposit)
            {
                ApplicationArea = All;
                Caption = 'Calculate Deposit';
                ToolTip = 'Calculate the deposit amount based on setup configuration.';
                Image = CalculateLines;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    CustomOrderProcessor: Codeunit "Custom Order Processor";
                begin
                    CustomOrderProcessor.SetDepositAmount(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
