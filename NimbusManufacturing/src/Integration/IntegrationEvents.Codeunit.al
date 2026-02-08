namespace Nubimancy.Manufacturing;

/// <summary>
/// Central integration event publisher for NimbusManufacturing extension.
/// All integration events are defined here to provide a single contract point for dependent extensions.
/// </summary>
codeunit 83799 IntegrationEvents
{
    // ================================================================================================
    // CUSTOM ORDER MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before submitting a custom order for approval.
    /// Use this event to add custom validation or modify order data before approval workflow.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeSubmitForApproval(OrderNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after submitting a custom order for approval.
    /// Use this event to trigger approval notifications or integrate with workflow systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterSubmitForApproval(var CustomOrder: Record "Custom Order")
    begin
    end;

    /// <summary>
    /// Raised before approving a custom order.
    /// Use this event to validate approval criteria or enforce authorization rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeApproveOrder(OrderNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after approving a custom order.
    /// Use this event to trigger production order creation or send approval notifications.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterApproveOrder(var CustomOrder: Record "Custom Order")
    begin
    end;

    /// <summary>
    /// Raised before creating a production order from a custom order.
    /// Use this event to customize production order creation logic or add custom fields.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCreateProductionOrder(OrderNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after creating a production order from a custom order.
    /// Use this event to populate additional production data or create related records.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCreateProductionOrder(var CustomOrder: Record "Custom Order"; var ProductionOrder: Record "Production Order")
    begin
    end;

    /// <summary>
    /// Raised before calculating deposit amount for a custom order.
    /// Use this event to provide custom deposit calculation logic or apply special rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateDeposit(OrderNo: Code[20]; OrderAmount: Decimal; var DepositAmount: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating deposit amount for a custom order.
    /// Use this event to adjust deposit amounts or log calculations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateDeposit(OrderNo: Code[20]; OrderAmount: Decimal; var DepositAmount: Decimal)
    begin
    end;

    // ================================================================================================
    // PRODUCTION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before validating component availability for a production order.
    /// Use this event to provide custom availability logic or reserve components.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateComponentAvailability(ProductionOrderNo: Code[20]; var IsAvailable: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating component availability for a production order.
    /// Use this event to create purchase orders for missing components or send alerts.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterValidateComponentAvailability(ProductionOrderNo: Code[20]; var IsAvailable: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before calculating BOM cost.
    /// Use this event to provide custom cost calculation logic or apply cost adjustments.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateBOMCost(BOMNo: Code[20]; var TotalCost: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating BOM cost.
    /// Use this event to update standard costs or log cost calculations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateBOMCost(BOMNo: Code[20]; var TotalCost: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before calculating work center load and capacity.
    /// Use this event to provide custom capacity calculation or apply scheduling rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateWorkCenterLoad(WorkCenterNo: Code[20]; StartDate: Date; EndDate: Date; var TotalLoad: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating work center load and capacity.
    /// Use this event to trigger capacity alerts or update scheduling dashboards.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateWorkCenterLoad(WorkCenterNo: Code[20]; StartDate: Date; EndDate: Date; var TotalLoad: Decimal)
    begin
    end;

    // ================================================================================================
    // QUALITY MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before evaluating a quality measurement against thresholds.
    /// Use this event to provide custom evaluation logic or override threshold rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeEvaluateMeasurement(CheckpointCode: Code[20]; MeasuredValue: Decimal; var Result: Enum "Quality Result"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after evaluating a quality measurement.
    /// Use this event to trigger quality alerts, create incidents, or update quality statistics.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterEvaluateMeasurement(CheckpointCode: Code[20]; MeasuredValue: Decimal; var Result: Enum "Quality Result")
    begin
    end;

    /// <summary>
    /// Raised before creating a quality incident.
    /// Use this event to customize incident data or prevent incident creation based on rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCreateIncident(ProductionOrderNo: Code[20]; CheckpointCode: Code[20]; Description: Text[250]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after creating a quality incident.
    /// Use this event to send incident notifications, trigger corrective actions, or integrate with quality systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCreateIncident(var QualityIncident: Record "Quality Incident")
    begin
    end;

    /// <summary>
    /// Raised before validating that all quality checkpoints have passed.
    /// Use this event to provide custom validation logic or apply exception rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeAllCheckpointsPassed(ProductionOrderNo: Code[20]; var AllPassed: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating that all quality checkpoints have passed.
    /// Use this event to release production orders or trigger next workflow steps.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterAllCheckpointsPassed(ProductionOrderNo: Code[20]; var AllPassed: Boolean)
    begin
    end;

    // ================================================================================================
    // RETAIL MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before analyzing demand for retail locations.
    /// Use this event to customize demand analysis logic or apply forecasting algorithms.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeAnalyzeDemand(LocationCode: Code[10]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after analyzing demand for retail locations.
    /// Use this event to generate replenishment orders or trigger reorder workflows.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterAnalyzeDemand(LocationCode: Code[10])
    begin
    end;

    /// <summary>
    /// Raised before suggesting transfers to balance inventory across locations.
    /// Use this event to customize transfer suggestion logic or apply allocation rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeSuggestTransfer(TargetLocationCode: Code[10]; ItemNo: Code[20]; Quantity: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after suggesting transfers to balance inventory across locations.
    /// Use this event to create transfer orders automatically or log transfer suggestions.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterSuggestTransfer(TargetLocationCode: Code[10]; ItemNo: Code[20]; Quantity: Decimal; SourceLocationCode: Code[10])
    begin
    end;

    // ================================================================================================
    // SETUP MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before validating Production Order Nos. number series.
    /// Use this event to provide custom number series validation or prevent changes.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateProductionOrderNos(var ManufacturingSetup: Record "Manufacturing Setup"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating Production Order Nos. number series.
    /// Use this event to update related configuration or log number series changes.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterValidateProductionOrderNos(var ManufacturingSetup: Record "Manufacturing Setup")
    begin
    end;

    /// <summary>
    /// Raised before validating Retail Integration setting.
    /// Use this event to check prerequisites or prevent enabling retail integration.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateEnableRetailIntegration(var ManufacturingSetup: Record "Manufacturing Setup"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating Retail Integration setting.
    /// Use this event to initialize retail configuration or create retail location profiles.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterValidateEnableRetailIntegration(var ManufacturingSetup: Record "Manufacturing Setup")
    begin
    end;
}
