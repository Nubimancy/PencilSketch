namespace Nubimancy.Manufacturing.CustomOrder;

using Nubimancy.Manufacturing.Production;
using Nubimancy.Manufacturing;

codeunit 83040 CustomOrderProcessor
{
    TableNo = "Custom Order";

    trigger OnRun()
    begin
    end;

    procedure SubmitForApproval(var CustomOrder: Record "Custom Order")
    var
        IntEvents: Codeunit IntegrationEvents;
        ErrorInfo: ErrorInfo;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeSubmitForApproval(CustomOrder."No.", IsHandled);
        if IsHandled then
            exit;

        with CustomOrder do begin
            TestField("No.");
            TestField("Customer No.");
            TestField(Description);
            TestField("Quoted Price");

            if "Approval Status" = "Approval Status"::Approved then begin
                ErrorInfo.Title := 'Order Already Approved';
                ErrorInfo.Message := StrSubstNo(OrderAlreadyApprovedErr, "No.");
                ErrorInfo.AddAction('View Custom Order', Codeunit::"Custom Order Processor", 'ViewCustomOrder');
                Error(ErrorInfo);
            end;

            "Approval Status" := "Approval Status"::Pending;
            if "Order Status" = "Order Status"::" " then
                "Order Status" := "Order Status"::Inquiry;

            Modify(true);
            Message(OrderSubmittedMsg, "No.");
        end;

        IntEvents.OnAfterSubmitForApproval(CustomOrder);
    end;

    procedure ApproveOrder(var CustomOrder: Record "Custom Order")
    var
        IntEvents: Codeunit IntegrationEvents;
        ErrorInfo: ErrorInfo;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeApproveOrder(CustomOrder."No.", IsHandled);
        if IsHandled then
            exit;

        with CustomOrder do begin
            TestField("No.");
            TestField("Approval Status", "Approval Status"::Pending);
            TestField("Deposit Amount");

            if not "Deposit Received" then begin
                ErrorInfo.Title := 'Deposit Not Received';
                ErrorInfo.Message := StrSubstNo(DepositNotReceivedErr, "No.");
                ErrorInfo.AddAction('Edit Custom Order', Codeunit::"Custom Order Processor", 'EditCustomOrder');
                ErrorInfo.AddAction('View Payment History', Codeunit::"Custom Order Processor", 'ViewPayments');
                Error(ErrorInfo);
            end;

            "Approval Status" := "Approval Status"::Approved;
            "Order Status" := "Order Status"::Approved;

            ApplyCustomOrderProcessors(CustomOrder);
            Modify(true);
            Message(OrderApprovedMsg, "No.");
        end;

        IntEvents.OnAfterApproveOrder(CustomOrder);
    end;

    procedure CreateProductionOrder(OrderNo: Code[20]): Code[20]
    var
        IntEvents: Codeunit IntegrationEvents;
        CustomOrder: Record "Custom Order";
        ProductionOrder: Record "Production Order";
        ProductionOrderHeader: Record "Production Order";
        ErrorInfo: ErrorInfo;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCreateProductionOrder(OrderNo, IsHandled);
        if IsHandled then
            exit;

        CustomOrder.Get(OrderNo);
        CustomOrder.TestField("Approval Status", CustomOrder."Approval Status"::Approved);
        CustomOrder.TestField("Customer No.");

        if CustomOrder."Production Order No." <> '' then begin
            ErrorInfo.Title := 'Production Order Already Exists';
            ErrorInfo.Message := StrSubstNo(ProductionOrderExistsErr, OrderNo, CustomOrder."Production Order No.");
            ErrorInfo.AddAction('View Production Order', Codeunit::"Custom Order Processor", 'ViewProductionOrder');
            Error(ErrorInfo);
        end;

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

            IntEvents.OnAfterCreateProductionOrder(CustomOrder, ProductionOrderHeader);

            exit(ProductionOrderHeader."No.");
        end;
    end;

    procedure CalculateDeposit(OrderNo: Code[20]): Decimal
    var
        IntEvents: Codeunit IntegrationEvents;
        ManufacturingSetup: Record ManufacturingSetup;
        CustomOrder: Record "Custom Order";
        DepositAmount: Decimal;
        IsHandled: Boolean;
    begin
        CustomOrder.Get(OrderNo);
        CustomOrder.TestField("Quoted Price");

        ManufacturingSetup.Get();
        DepositAmount := Round(CustomOrder."Quoted Price" * ManufacturingSetup.DefaultDepositPercentage, 0.01);

        IntEvents.OnBeforeCalculateDeposit(OrderNo, CustomOrder."Quoted Price", DepositAmount, IsHandled);
        if IsHandled then
            exit(DepositAmount);

        IntEvents.OnAfterCalculateDeposit(OrderNo, CustomOrder."Quoted Price", DepositAmount);

        exit(DepositAmount);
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

    local procedure ApplyCustomOrderProcessors(var CustomOrder: Record "Custom Order")
    var
        ProcessorOrdinal: Integer;
        ProcessorEnum: Enum CustomOrderProcessorStrategy;
        Processor: Interface ICustomOrderProcessor;
    begin
        foreach ProcessorOrdinal in Enum::CustomOrderProcessorStrategy.Ordinals() do begin
            ProcessorEnum := Enum::CustomOrderProcessorStrategy.FromInteger(ProcessorOrdinal);
            Processor := ProcessorEnum;
            Processor.ProcessOrder(CustomOrder);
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
