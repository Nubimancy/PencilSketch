namespace Nubimancy.Manufacturing.CustomOrder;

page 83041 "Custom Order Card"
{
    Caption = 'Custom Order Card';
    PageType = Card;
    SourceTable = "Custom Order";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for the custom order.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the custom order.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer number for this custom order.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the customer.';
                }
                field("Order Status"; Rec."Order Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the custom order.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the order was placed.';
                }
                field("Requested Delivery Date"; Rec."Requested Delivery Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery date requested by the customer.';
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the approval status of the custom order.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional notes or comments for this custom order.';
                    MultiLine = true;
                }
            }
            group(Pricing)
            {
                Caption = 'Pricing';

                field("Estimated Cost"; Rec."Estimated Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated cost to produce this custom order.';
                }
                field("Quoted Price"; Rec."Quoted Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the price quoted to the customer for this order.';
                }
                field("Deposit Amount"; Rec."Deposit Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the deposit amount required for this order.';
                }
                field("Deposit Received"; Rec."Deposit Received")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the deposit has been received from the customer.';
                }
            }
            group(Production)
            {
                Caption = 'Production';

                field("Production Order No."; Rec."Production Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the production order number linked to this custom order.';
                }
            }
            part(Specifications; "Custom Order Spec List")
            {
                ApplicationArea = All;
                Caption = 'Specifications';
                SubPageLink = "Order No." = field("No.");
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
                    CurrPage.Update(false);
                end;
            }
            action(CalculateDeposit)
            {
                ApplicationArea = All;
                Caption = 'Calculate Deposit';
                ToolTip = 'Calculate the deposit amount (30% of quoted price).';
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
        area(Navigation)
        {
            action(ProductionOrder)
            {
                ApplicationArea = All;
                Caption = 'Production Order';
                ToolTip = 'View the production order linked to this custom order.';
                Image = "Order";
                Enabled = Rec."Production Order No." <> '';

                trigger OnAction()
                var
                    ProductionOrder: Record "Production Order";
                begin
                    if Rec."Production Order No." <> '' then begin
                        ProductionOrder.SetRange(Status, ProductionOrder.Status::Released);
                        ProductionOrder.SetRange("No.", Rec."Production Order No.");
                        if ProductionOrder.FindFirst() then
                            Page.Run(Page::"Released Production Order", ProductionOrder);
                    end;
                end;
            }
        }
    }
}
