namespace Nubimancy.Supply;

/// <summary>
/// Central integration event publisher for NimbusSupply extension.
/// All integration events are defined here to provide a single contract point for dependent extensions.
/// </summary>
codeunit 81799 IntegrationEvents
{
    // ================================================================================================
    // INSTALLATION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before per-company installation of NimbusSupply.
    /// Use this event to validate prerequisites or prepare configuration.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeInstallPerCompany(var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after per-company installation of NimbusSupply.
    /// Use this event to create extension-specific setup records or initialize data.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterInstallPerCompany()
    begin
    end;

    // ================================================================================================
    // SETUP MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before inserting Supply Setup record.
    /// Use this event to set custom default values or validate prerequisites.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeInsertSupplySetup(var SupplySetup: Record SupplySetup; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after inserting Supply Setup record.
    /// Use this event to create dependent configuration records.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterInsertSupplySetup(var SupplySetup: Record SupplySetup)
    begin
    end;

    // ================================================================================================
    // LOGISTICS MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before adding a tracking entry to a shipment.
    /// Use this event to add custom validation or modify tracking data.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeAddTrackingEntry(ShipmentNo: Code[20]; ShipmentStatus: Enum "Shipment Status"; TrackingDescription: Text[250]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after adding a tracking entry to a shipment.
    /// Use this event to trigger notifications or integrate with external tracking systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterAddTrackingEntry(var ShipmentTrackingEntry: Record "Shipment Tracking Entry")
    begin
    end;

    /// <summary>
    /// Raised before updating shipment status.
    /// Use this event to validate status transitions or prevent invalid status changes.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeUpdateShipmentStatus(ShipmentNo: Code[20]; NewStatus: Enum "Shipment Status"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after updating shipment status.
    /// Use this event to trigger workflows, send notifications, or update related records.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterUpdateShipmentStatus(var ShipmentHeader: Record "Shipment Header"; OldStatus: Enum "Shipment Status")
    begin
    end;

    // ================================================================================================
    // ROUTE MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before calculating route totals (distance, transit time, difficulty).
    /// Use this event to provide custom calculation logic or adjust values.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateRouteTotals(RouteCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating route totals.
    /// Use this event to validate calculation results or update dependent data.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateRouteTotals(var RouteHeader: Record "Route Header")
    begin
    end;

    /// <summary>
    /// Raised before calculating route cost based on distance and difficulty.
    /// Use this event to provide custom cost calculation algorithms.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateRouteCost(RouteCode: Code[20]; var CalculatedCost: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating route cost.
    /// Use this event to apply additional cost adjustments or log calculations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateRouteCost(RouteCode: Code[20]; var CalculatedCost: Decimal)
    begin
    end;

    // ================================================================================================
    // ORDERS MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before creating a shipment from a transfer order.
    /// Use this event to validate transfer data or customize shipment creation logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCreateShipmentFromTransfer(TransferNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after creating a shipment from a transfer order.
    /// Use this event to populate additional shipment fields or create related records.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCreateShipmentFromTransfer(var ShipmentHeader: Record "Shipment Header"; var TransferHeader: Record "Transfer Header")
    begin
    end;

    // ================================================================================================
    // WAREHOUSE MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before calculating zone utilization percentage.
    /// Use this event to provide custom utilization calculation logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetZoneUtilization(LocationCode: Code[10]; ZoneCode: Code[20]; var UtilizationPercentage: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating zone utilization percentage.
    /// Use this event to adjust utilization values or trigger capacity alerts.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetZoneUtilization(LocationCode: Code[10]; ZoneCode: Code[20]; var UtilizationPercentage: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before allocating shared facility costs across zones.
    /// Use this event to customize cost allocation logic or apply allocation rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeAllocateSharedCost(LocationCode: Code[10]; TotalCost: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after allocating shared facility costs across zones.
    /// Use this event to post cost entries or update cost accounting records.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterAllocateSharedCost(LocationCode: Code[10]; TotalCost: Decimal)
    begin
    end;
}
