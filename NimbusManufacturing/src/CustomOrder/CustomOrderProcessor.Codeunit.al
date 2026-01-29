namespace Nubimancy.Manufacturing.CustomOrder;

using Nubimancy.Manufacturing.Production;

codeunit 83040 "Custom Order Processor"
{
    TableNo = "Custom Order";

    trigger OnRun()
    begin
    end;

    procedure SubmitForApproval(var CustomOrder: Record "Custom Order")
    begin
        with CustomOrder do begin
            TestField("No.");
            TestField("Customer No.");
            TestField(Description);
            TestField("Quoted Price");

            if "Approval Status" = "Approval Status"::Approved then
                Error(OrderAlreadyApprovedErr, "No.");

            "Approval Status" := "Approval Status"::Pending;
            if "Order Status" = "Order Status"::" " then
                "Order Status" := "Order Status"::Inquiry;

            Modify(true);
            Message(OrderSubmittedMsg, "No.");
        end;
    end;

    procedure ApproveOrder(var CustomOrder: Record "Custom Order")
    begin
        with CustomOrder do begin
            TestField("No.");
            TestField("Approval Status", "Approval Status"::Pending);
            TestField("Deposit Amount");

            if not "Deposit Received" then
                Error(DepositNotReceivedErr, "No.");

            "Approval Status" := "Approval Status"::Approved;
            "Order Status" := "Order Status"::Approved;

            Modify(true);
            Message(OrderApprovedMsg, "No.");
        end;
    end;

    procedure CreateProductionOrder(OrderNo: Code[20]): Code[20]
    var
        CustomOrder: Record "Custom Order";
        ProductionOrder: Record "Production Order";
        ProductionOrderHeader: Record "Production Order";
    begin
        CustomOrder.Get(OrderNo);
        CustomOrder.TestField("Approval Status", CustomOrder."Approval Status"::Approved);
        CustomOrder.TestField("Customer No.");

        if CustomOrder."Production Order No." <> '' then
            Error(ProductionOrderExistsErr, OrderNo, CustomOrder."Production Order No.");

        // Create a new production order (placeholder - actual implementation would depend on BC setup)
        // This is a simplified version showing the pattern
        ProductionOrderHeader.Init();
        ProductionOrderHeader.Status := ProductionOrderHeader.Status::Released;
        ProductionOrderHeader."No." := '';  // Let BC assign number
        ProductionOrderHeader.Description := CopyStr(CustomOrder.Description, 1, MaxStrLen(ProductionOrderHeader.Description));
        ProductionOrderHeader."Source Type" := ProductionOrderHeader."Source Type"::Item;
        ProductionOrderHeader."Due Date" := CustomOrder."Requested Delivery Date";
        if ProductionOrderHeader.Insert(true) then begin
            CustomOrder."Production Order No." := ProductionOrderHeader."No.";
            CustomOrder."Order Status" := CustomOrder."Order Status"::InProduction;
            CustomOrder.Modify(true);

            Message(ProductionOrderCreatedMsg, ProductionOrderHeader."No.", OrderNo);
            exit(ProductionOrderHeader."No.");
        end;
    end;

    procedure CalculateDeposit(OrderNo: Code[20]): Decimal
    var
        CustomOrder: Record "Custom Order";
        DepositPercentage: Decimal;
    begin
        CustomOrder.Get(OrderNo);
        CustomOrder.TestField("Quoted Price");

        DepositPercentage := 0.30; // 30% deposit
        exit(Round(CustomOrder."Quoted Price" * DepositPercentage, 0.01));
    end;

    procedure SetDepositAmount(var CustomOrder: Record "Custom Order")
    var
        CalculatedDeposit: Decimal;
    begin
        if CustomOrder."Quoted Price" <> 0 then begin
            CalculatedDeposit := CalculateDeposit(CustomOrder."No.");
            if CustomOrder."Deposit Amount" <> CalculatedDeposit then begin
                CustomOrder."Deposit Amount" := CalculatedDeposit;
                CustomOrder.Modify(true);
            end;
        end;
    end;

    var
        OrderAlreadyApprovedErr: Label 'Custom Order %1 is already approved and cannot be resubmitted.';
        OrderSubmittedMsg: Label 'Custom Order %1 has been submitted for approval.';
        OrderApprovedMsg: Label 'Custom Order %1 has been approved.';
        DepositNotReceivedErr: Label 'Cannot approve Custom Order %1 because the deposit has not been received.';
        ProductionOrderExistsErr: Label 'Custom Order %1 already has Production Order %2 assigned.';
        ProductionOrderCreatedMsg: Label 'Production Order %1 has been created for Custom Order %2.';
}
