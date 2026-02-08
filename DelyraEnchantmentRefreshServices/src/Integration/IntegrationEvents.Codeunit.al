namespace Delyra.EnchantmentRefresh;

/// <summary>
/// Central integration event publisher for DelyraEnchantmentRefreshServices extension.
/// All integration events are defined here to provide a single contract point for dependent extensions.
/// </summary>
codeunit 60799 IntegrationEvents
{
    // ================================================================================================
    // CONTRACT MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before activating an enchantment refresh contract.
    /// Use this event to add custom validation or pre-activation setup.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeActivateContract(var EnchantmentRefreshContract: Record "Enchantment Refresh Contract"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after activating an enchantment refresh contract.
    /// Use this event to trigger auto-scheduling or notify stakeholders.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterActivateContract(var EnchantmentRefreshContract: Record "Enchantment Refresh Contract")
    begin
    end;

    /// <summary>
    /// Raised before renewing an enchantment refresh contract.
    /// Use this event to inject approval workflow or validate renewal eligibility.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeRenewContract(var EnchantmentRefreshContract: Record "Enchantment Refresh Contract"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after renewing an enchantment refresh contract.
    /// Use this event to update schedules or notify customers.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterRenewContract(var EnchantmentRefreshContract: Record "Enchantment Refresh Contract")
    begin
    end;

    /// <summary>
    /// Raised before suspending an enchantment refresh contract.
    /// Use this event to validate suspension eligibility or cancel dependent orders.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeSuspendContract(var EnchantmentRefreshContract: Record "Enchantment Refresh Contract"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after suspending an enchantment refresh contract.
    /// Use this event to clean up scheduled work or notify stakeholders.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterSuspendContract(var EnchantmentRefreshContract: Record "Enchantment Refresh Contract")
    begin
    end;

    /// <summary>
    /// Raised before validating refresh frequency on contract activation.
    /// Use this event to enforce business rules for minimum/maximum frequency.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateRefreshFrequency(ContractNo: Code[20]; RefreshFrequencyDays: Integer; var IsValid: Boolean; var IsHandled: Boolean)
    begin
    end;

    // ================================================================================================
    // CORE MODEL MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before validating potency percentage.
    /// Use this event to apply custom potency thresholds or auto-set status.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidatePotency(ItemNo: Code[20]; var PotencyPct: Decimal; var Status: Enum "Enchantment Potency Status"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating potency percentage.
    /// Use this event to trigger degradation alerts or quality checks.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterValidatePotency(ItemNo: Code[20]; PotencyPct: Decimal; Status: Enum "Enchantment Potency Status")
    begin
    end;

    /// <summary>
    /// Raised before determining potency thresholds for status transitions.
    /// Use this event to define enchantment type-specific thresholds.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetPotencyThresholds(EnchantmentType: Code[20]; var FullStrength: Decimal; var Diminished: Decimal; var CriticallyLow: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before validating refresh frequency on contract.
    /// Use this event to enforce type-specific minimum frequencies.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateContractFrequency(ContractNo: Code[20]; RefreshFrequencyDays: Integer; var IsValid: Boolean; var ValidationMessage: Text; var IsHandled: Boolean)
    begin
    end;

    // ================================================================================================
    // DEGRADATION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before predicting degradation rate.
    /// Use this event to provide custom degradation models or external service integration.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforePredictDegradationRate(ItemNo: Code[20]; EnchantmentType: Code[20]; CurrentPotencyPct: Decimal; var DegradationRatePctPerDay: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after predicting degradation rate.
    /// Use this event to log predictions or adjust scheduling.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterPredictDegradationRate(ItemNo: Code[20]; EnchantmentType: Code[20]; CurrentPotencyPct: Decimal; DegradationRatePctPerDay: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before generating automatic schedule from contract.
    /// Use this event to customize schedule generation rules or apply capacity constraints.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGenerateSchedule(ContractNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after generating automatic schedule.
    /// Use this event to trigger conflict detection or notify schedulers.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGenerateSchedule(ContractNo: Code[20]; ScheduleEntries: Integer)
    begin
    end;

    /// <summary>
    /// Raised before adding schedule conflict detection.
    /// Use this event to implement custom conflict resolution logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCheckScheduleConflict(ScheduledDate: Date; ItemNo: Code[20]; var HasConflict: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before performing capacity planning.
    /// Use this event to validate resource availability or suggest alternative dates.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCheckCapacity(ScheduledDate: Date; RequiredCapacity: Decimal; var AvailableCapacity: Decimal; var IsHandled: Boolean)
    begin
    end;

    // ================================================================================================
    // INTEGRATION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before validating base potency percentage on item.
    /// Use this event to enforce range validation (0-100%) or apply defaults.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateBasePotency(ItemNo: Code[20]; var BasePotencyPct: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating base potency percentage.
    /// Use this event to sync with external systems or update dependent records.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterValidateBasePotency(ItemNo: Code[20]; BasePotencyPct: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before checking enchantment compatibility.
    /// Use this event to implement compatibility matrix logic for enchantment combinations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCheckEnchantmentCompatibility(ItemNo: Code[20]; EnchantmentType1: Code[20]; EnchantmentType2: Code[20]; var IsCompatible: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before tracking enchantment on BOM line.
    /// Use this event to validate enchantment requirements or apply business rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeTrackBOMEnchantment(ProductionBOMNo: Code[20]; LineNo: Integer; EnchantmentType: Code[20]; var IsHandled: Boolean)
    begin
    end;

    // ================================================================================================
    // MATERIAL MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before checking material potency.
    /// Use this event to provide actual potency testing logic or integrate with lab systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCheckMaterialPotency(ItemNo: Code[20]; LotNo: Code[50]; var PotencyPct: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after checking material potency.
    /// Use this event to log results or trigger quality alerts.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCheckMaterialPotency(ItemNo: Code[20]; LotNo: Code[50]; PotencyPct: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before validating material expiration.
    /// Use this event to apply custom expiration rules based on moon phase or storage conditions.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateExpiration(ItemNo: Code[20]; ExpirationDate: Date; var IsExpired: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised when material is approaching expiration.
    /// Use this event to trigger automatic expiration alerts or reorder suggestions.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnMaterialExpirationWarning(ItemNo: Code[20]; LotNo: Code[50]; ExpirationDate: Date; DaysRemaining: Integer)
    begin
    end;

    /// <summary>
    /// Raised before suggesting material substitution.
    /// Use this event to provide intelligent substitute recommendations based on potency and availability.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeSuggestSubstitute(ItemNo: Code[20]; RequiredPotencyPct: Decimal; var SubstituteItemNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before tracking material provenance.
    /// Use this event to validate harvest conditions or certification requirements.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeTrackProvenance(ItemNo: Code[20]; LotNo: Code[50]; OriginLocation: Code[10]; HarvestDate: Date; MoonPhase: Code[20]; var IsHandled: Boolean)
    begin
    end;

    // ================================================================================================
    // PROCESS MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before executing a process step.
    /// Use this event to implement actual step execution logic or integrate with equipment.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeExecuteProcessStep(var RefreshProcessStep: Record "Refresh Process Step"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after executing a process step.
    /// Use this event to trigger next step or update order status.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterExecuteProcessStep(var RefreshProcessStep: Record "Refresh Process Step")
    begin
    end;

    /// <summary>
    /// Raised before creating refresh process order from template.
    /// Use this event to customize order creation or apply business rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCreateOrderFromTemplate(TemplateCode: Code[20]; ItemNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after creating refresh process order.
    /// Use this event to initialize steps or schedule resources.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCreateOrderFromTemplate(var RefreshProcessOrder: Record "Refresh Process Order")
    begin
    end;

    /// <summary>
    /// Raised before validating quality gate for process step.
    /// Use this event to implement quality check logic or integrate with testing systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateQualityGate(OrderNo: Code[20]; StepNo: Integer; var QualityPassed: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after failing quality gate.
    /// Use this event to trigger error handling, rollback, or rework processes.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnQualityGateFailed(OrderNo: Code[20]; StepNo: Integer; FailureReason: Text)
    begin
    end;

    /// <summary>
    /// Raised before applying step cost to order.
    /// Use this event to customize cost allocation or apply overhead.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeApplyStepCost(OrderNo: Code[20]; StepNo: Integer; var StepCost: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before approving high-value refresh order.
    /// Use this event to implement approval workflow logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeApproveOrder(var RefreshProcessOrder: Record "Refresh Process Order"; var IsApproved: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after completing refresh process order.
    /// Use this event to update inventory, trigger notifications, or integrate with mobile systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCompleteOrder(var RefreshProcessOrder: Record "Refresh Process Order")
    begin
    end;
}
