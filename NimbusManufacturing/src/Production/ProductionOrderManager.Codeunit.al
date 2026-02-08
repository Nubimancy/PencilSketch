namespace Nubimancy.Manufacturing.Production;

using Nubimancy.Manufacturing;
using Nubimancy.Manufacturing.Setup;

codeunit 83010 ProductionOrderManager
{
    /// <summary>
    /// Validates that all required components are available for the production order.
    /// </summary>
    /// <param name="ProductionOrderNo">The production order number to validate.</param>
    /// <returns>True if all components are available, false otherwise.</returns>
    procedure ValidateComponentAvailability(ProductionOrderNo: Code[20]): Boolean
    var
        IntEvents: Codeunit IntegrationEvents;
        ProductionOrder: Record "Production Order";
        ProdOrderLine: Record "Prod. Order Line";
        ProdOrderComponent: Record "Prod. Order Component";
        Item: Record Item;
        AvailableQuantity: Decimal;
        IsAvailable: Boolean;
        IsHandled: Boolean;
    begin
        IsAvailable := true;
        IntEvents.OnBeforeValidateComponentAvailability(ProductionOrderNo, IsAvailable, IsHandled);
        if IsHandled then
            exit(IsAvailable);

        if not ProductionOrder.Get(ProductionOrder.Status::Released, ProductionOrderNo) then
            exit(false);

        ProdOrderLine.SetRange(Status, ProductionOrder.Status);
        ProdOrderLine.SetRange("Prod. Order No.", ProductionOrderNo);
        ProdOrderLine.SetLoadFields(Status, "Prod. Order No.", "Line No.");
        if ProdOrderLine.FindSet() then
            repeat
                ProdOrderComponent.SetRange(Status, ProdOrderLine.Status);
                ProdOrderComponent.SetRange("Prod. Order No.", ProdOrderLine."Prod. Order No.");
                ProdOrderComponent.SetRange("Prod. Order Line No.", ProdOrderLine."Line No.");
                ProdOrderComponent.SetLoadFields("Item No.", "Expected Quantity");
                if ProdOrderComponent.FindSet() then
                    repeat
                        Item.SetLoadFields(Inventory);
                        Item.SetAutoCalcFields(Inventory);
                        if Item.Get(ProdOrderComponent."Item No.") then begin
                            Item.CalcFields(Inventory);
                            AvailableQuantity := Item.Inventory;
                            if AvailableQuantity < ProdOrderComponent."Expected Quantity" then begin
                                IsAvailable := false;
                                IntEvents.OnAfterValidateComponentAvailability(ProductionOrderNo, IsAvailable);
                                exit(false);
                            end;
                        end;
                    until ProdOrderComponent.Next() = 0;
            until ProdOrderLine.Next() = 0;

        IntEvents.OnAfterValidateComponentAvailability(ProductionOrderNo, IsAvailable);
        exit(true);
    end;

    /// <summary>
    /// Sets the priority rating for a production order.
    /// </summary>
    /// <param name="ProdOrder">The production order record to update.</param>
    /// <param name="Priority">The priority level (configured in setup).</param>
    procedure SetPriority(var ProdOrder: Record "Production Order"; Priority: Integer)
    var
        ManufacturingSetup: Record ManufacturingSetup;
        InvalidPriorityErr: Label 'Priority must be between %1 and %2.';
        ErrorInfo: ErrorInfo;
    begin
        ManufacturingSetup.Get();

        if (Priority < ManufacturingSetup.MinPriorityRating) or (Priority > ManufacturingSetup.MaxPriorityRating) then begin
            ErrorInfo.Title := 'Invalid Priority';
            ErrorInfo.Message := StrSubstNo(InvalidPriorityErr, ManufacturingSetup.MinPriorityRating, ManufacturingSetup.MaxPriorityRating);
            ErrorInfo.AddAction('Edit Production Order', Codeunit::"Production Order Manager", 'EditProductionOrder');
            Error(ErrorInfo);
        end;

        ProdOrder.Validate("Priority Rating", Priority);
        ProdOrder.Modify(true);
    end;

    /// <summary>
    /// Gets the current production status as a descriptive text.
    /// </summary>
    /// <param name="ProductionOrderNo">The production order number.</param>
    /// <returns>Descriptive text of the production status.</returns>
    procedure GetProductionStatus(ProductionOrderNo: Code[20]): Text
    var
        ProductionOrder: Record "Production Order";
    begin
        if ProductionOrder.Get(ProductionOrder.Status::Released, ProductionOrderNo) then begin
            case ProductionOrder.Status of
                ProductionOrder.Status::Simulated:
                    exit('Simulated - Planning Stage');
                ProductionOrder.Status::Planned:
                    exit('Planned - Awaiting Release');
                ProductionOrder.Status::"Firm Planned":
                    exit('Firm Planned - Materials Reserved');
                ProductionOrder.Status::Released:
                    exit('Released - In Production');
                ProductionOrder.Status::Finished:
                    exit('Finished - Production Complete');
            end;
        end;

        exit('Unknown Status');
    end;
}
