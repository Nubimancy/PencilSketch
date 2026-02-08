namespace Bran.ScrollProcessing;

/// <summary>
/// Central integration event publisher for BranArcaneScrollProcessing extension.
/// All integration events are defined here to provide a single contract point for dependent extensions.
/// </summary>
codeunit 51799 IntegrationEvents
{
    // ================================================================================================
    // SCROLL ORDER MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before processing an incoming scroll.
    /// Use this event to inject custom pre-processing logic or validation.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeProcessIncomingScroll(var ScrollOrder: Record "Scroll Order"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after processing an incoming scroll.
    /// Use this event to trigger notifications or integrate with external systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterProcessIncomingScroll(var ScrollOrder: Record "Scroll Order")
    begin
    end;

    /// <summary>
    /// Raised before parsing scroll content.
    /// Use this event to provide custom parsing logic for specific scroll formats.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeParseScrollContent(ScrollContent: Text[2048]; var SenderCode: Code[20]; var ItemNo: Code[20]; var Quantity: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after parsing scroll content.
    /// Use this event to validate or modify parsed values.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterParseScrollContent(ScrollContent: Text[2048]; var SenderCode: Code[20]; var ItemNo: Code[20]; var Quantity: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before authenticating a scroll sender.
    /// Use this event to provide custom authentication methods or security checks.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeAuthenticateScroll(SenderCode: Code[20]; ScrollSignature: Text[250]; var AuthStatus: Enum "Scroll Auth Status"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after authenticating a scroll sender.
    /// Use this event to log authentication attempts or trigger security alerts.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterAuthenticateScroll(SenderCode: Code[20]; ScrollSignature: Text[250]; var AuthStatus: Enum "Scroll Auth Status")
    begin
    end;

    /// <summary>
    /// Raised before creating sales order from scroll.
    /// Use this event to customize order creation or apply business rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCreateSalesOrder(var ScrollOrder: Record "Scroll Order"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after creating sales order from scroll.
    /// Use this event to populate additional order fields or trigger workflows.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCreateSalesOrder(var ScrollOrder: Record "Scroll Order"; SalesOrderNo: Code[20])
    begin
    end;

    // ================================================================================================
    // SCRYING MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before calling external scrying service.
    /// Use this event to modify request parameters or provide custom service routing.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCallScryingService(ServiceProviderCode: Code[20]; ItemNo: Code[20]; LocationCode: Code[10]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calling external scrying service.
    /// Use this event to log service calls or handle response errors.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCallScryingService(ServiceProviderCode: Code[20]; ItemNo: Code[20]; LocationCode: Code[10]; InventoryQuantity: Decimal; AccuracyLevel: Enum "Scrying Accuracy")
    begin
    end;

    /// <summary>
    /// Raised before updating inventory from scrying result.
    /// Use this event to validate scrying accuracy or apply confidence thresholds.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeUpdateInventoryFromScrying(ItemNo: Code[20]; LocationCode: Code[10]; ScryedQuantity: Decimal; AccuracyLevel: Enum "Scrying Accuracy"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after updating inventory from scrying result.
    /// Use this event to create adjustments or trigger reconciliation.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterUpdateInventoryFromScrying(ItemNo: Code[20]; LocationCode: Code[10]; OldQuantity: Decimal; NewQuantity: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before logging scrying update.
    /// Use this event to customize audit trail or apply retention policies.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeLogScryingUpdate(ItemNo: Code[20]; LocationCode: Code[10]; UpdateType: Text[50]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after logging scrying update.
    /// Use this event to trigger monitoring alerts or compliance reporting.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterLogScryingUpdate(var ScryingUpdateLog: Record "Scrying Update Log")
    begin
    end;

    // ================================================================================================
    // CLIMATE MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before calculating preservation effectiveness.
    /// Use this event to provide custom effectiveness calculation algorithms.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateEffectiveness(var PreservationEffectiveness: Record "Preservation Effectiveness"; var CurrentEffectiveness: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating preservation effectiveness.
    /// Use this event to trigger alerts for degraded effectiveness or update dashboards.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateEffectiveness(var PreservationEffectiveness: Record "Preservation Effectiveness"; CurrentEffectiveness: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before validating climate compatibility.
    /// Use this event to add custom compatibility rules or temporary exceptions.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateClimateCompatibility(ItemNo: Code[20]; LocationCode: Code[10]; var IsCompatible: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating climate compatibility.
    /// Use this event to log incompatibility warnings or suggest alternatives.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterValidateClimateCompatibility(ItemNo: Code[20]; LocationCode: Code[10]; var IsCompatible: Boolean; IncompatibilityReason: Text)
    begin
    end;

    /// <summary>
    /// Raised before determining preservation status.
    /// Use this event to customize status thresholds or add custom status levels.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeDeterminePreservationStatus(CurrentEffectiveness: Decimal; var Status: Enum "Preservation Status"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after determining preservation status.
    /// Use this event to trigger workflow actions based on status changes.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterDeterminePreservationStatus(CurrentEffectiveness: Decimal; var Status: Enum "Preservation Status")
    begin
    end;

    /// <summary>
    /// Raised before calculating next renewal date.
    /// Use this event to apply custom renewal scheduling logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateNextRenewalDate(ItemNo: Code[20]; LocationCode: Code[10]; var RenewalDate: Date; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating next renewal date.
    /// Use this event to create reminder tasks or schedule maintenance.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateNextRenewalDate(ItemNo: Code[20]; LocationCode: Code[10]; var RenewalDate: Date)
    begin
    end;

    /// <summary>
    /// Raised before checking preservation alerts.
    /// Use this event to customize alert criteria or severity levels.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCheckPreservationAlerts(var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after checking preservation alerts.
    /// Use this event to send notifications or create work orders for renewal.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCheckPreservationAlerts(AlertCount: Integer)
    begin
    end;
}
