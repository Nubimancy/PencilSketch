namespace Nubimancy.Manufacturing.CustomOrder;

page 83041 CustomOrderCard
{
    Caption = 'Custom Order Card';
    PageType = Card;
    AboutTitle = 'About Custom Order';
    AboutText = 'View and edit detailed information for a custom order. Manage order details, specifications, pricing, deposits, approvals, and production orders. Navigate related records using the navigation pane.';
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
                field("Approval Status"; Rec."Approval Status")
                {
                    ApplicationArea = All;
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
                }
                field("Deposit Amount"; Rec."Deposit Amount")
                {
                    ApplicationArea = All;
                }
                field("Deposit Received"; Rec."Deposit Received")
                {
                    ApplicationArea = All;
                }
            }
            group(Production)
            {
                Caption = 'Production';

                field("Production Order No."; Rec."Production Order No.")
                {
                    ApplicationArea = All;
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
