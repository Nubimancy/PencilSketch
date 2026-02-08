namespace Delyra.MultiplanarWork;

/// <summary>
/// Central integration event publisher for DelyraMultiplanarWorkCenters extension.
/// All integration events are defined here to provide a single contract point for dependent extensions.
/// </summary>
codeunit 59799 IntegrationEvents
{
    // ================================================================================================
    // FOUNDATION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before running safety check on dimensional work center.
    /// Use this event to add custom pre-check validation or prepare monitoring systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeRunSafetyCheck(WorkCenterCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after running safety check.
    /// Use this event to trigger notifications or integrate with external safety systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterRunSafetyCheck(WorkCenterCode: Code[20]; TestResult: Enum "Temporal Test Result"; DriftMagnitude: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before recording unstable safety check result.
    /// Use this event to trigger immediate safety protocols or alert stakeholders.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeRecordUnstableCheck(WorkCenterCode: Code[20]; DriftMagnitude: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after detecting unstable temporal anchor.
    /// Use this event to halt production or escalate safety concerns.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterDetectUnstableAnchor(WorkCenterCode: Code[20]; DriftMagnitude: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before validating time acceleration ratio change.
    /// Use this event to implement approval workflow for high acceleration ratios (e.g., >10.0).
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateTimeAcceleration(WorkCenterCode: Code[20]; var AccelerationRatio: Decimal; var IsValid: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after changing time acceleration ratio.
    /// Use this event to recalculate next safety check date or update schedules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterChangeTimeAcceleration(WorkCenterCode: Code[20]; NewAccelerationRatio: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before changing dimensional status.
    /// Use this event to prevent status change to Operational if safety checks overdue.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeChangeStatus(WorkCenterCode: Code[20]; var NewStatus: Enum "Dimensional Status"; var IsAllowed: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after changing dimensional status.
    /// Use this event to update capacity planning or notify production schedulers.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterChangeStatus(WorkCenterCode: Code[20]; NewStatus: Enum "Dimensional Status")
    begin
    end;

    /// <summary>
    /// Raised when safety check becomes overdue.
    /// Use this event to trigger automatic alerts or restrict work center usage.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnSafetyCheckOverdue(WorkCenterCode: Code[20]; NextCheckDate: Date; DaysOverdue: Integer)
    begin
    end;

    /// <summary>
    /// Raised before validating safety check interval change.
    /// Use this event to enforce minimum/maximum interval requirements.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateSafetyInterval(WorkCenterCode: Code[20]; var IntervalDays: Integer; var IsValid: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after changing safety check interval.
    /// Use this event to recalculate next safety check date.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterChangeSafetyInterval(WorkCenterCode: Code[20]; NewIntervalDays: Integer)
    begin
    end;

    // ================================================================================================
    // INTEGRATION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before processing demand signal from external system.
    /// Use this event to validate demand data or apply business rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeProcessDemandSignal(ItemNo: Code[20]; ShopLocationCode: Code[10]; DemandChangePercent: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after processing demand signal.
    /// Use this event to trigger production planning or persist demand adjustments to log table.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterProcessDemandSignal(ItemNo: Code[20]; ShopLocationCode: Code[10]; AdjustedDemandChange: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before suggesting optimal work center for production.
    /// Use this event to apply custom work center selection criteria or capacity constraints.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeSuggestOptimalWorkCenter(RequiredTimeAcceleration: Decimal; var WorkCenterCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after suggesting optimal work center.
    /// Use this event to log selection rationale or update capacity allocation.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterSuggestOptimalWorkCenter(RequiredTimeAcceleration: Decimal; WorkCenterCode: Code[20])
    begin
    end;

    /// <summary>
    /// Raised when no suitable work center is found.
    /// Use this event to trigger alternative production planning or escalate capacity shortage.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnNoSuitableWorkCenterFound(RequiredTimeAcceleration: Decimal; DeadlineRealDays: Integer)
    begin
    end;

    /// <summary>
    /// Raised before allocating capacity for demand.
    /// Use this event to validate work center availability or implement priority-based allocation.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeAllocateCapacity(WorkCenterCode: Code[20]; DimensionDays: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after allocating capacity.
    /// Use this event to update capacity dashboards or trigger downstream planning.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterAllocateCapacity(WorkCenterCode: Code[20]; DimensionDays: Integer)
    begin
    end;

    /// <summary>
    /// Raised before scheduling finished goods transfer.
    /// Use this event to validate transfer parameters or integrate with quality module.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeScheduleTransfer(ProductionOrderNo: Code[20]; TargetShopLocation: Code[10]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after successfully scheduling transfer.
    /// Use this event to trigger notifications or integrate with external portal shop system.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterScheduleTransfer(ProductionOrderNo: Code[20]; TargetShopLocation: Code[10])
    begin
    end;

    /// <summary>
    /// Raised when quality check fails before transfer.
    /// Use this event to trigger rework processes or quality escalation.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnTransferQualityCheckFailed(ProductionOrderNo: Code[20]; FailureReason: Text)
    begin
    end;

    // ================================================================================================
    // QUALITY MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before running full quality check.
    /// Use this event to prepare testing equipment or validate test prerequisites.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeRunFullQualityCheck(ProductionOrderNo: Code[20]; ItemNo: Code[20]; WorkCenterCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after completing full quality check.
    /// Use this event to trigger certification or notify quality inspectors.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterRunFullQualityCheck(ProductionOrderNo: Code[20]; ItemNo: Code[20]; AllTestsPassed: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before executing specific quality test type.
    /// Use this event to implement actual test measurement logic or integrate with lab systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeExecuteQualityTest(ProductionOrderNo: Code[20]; TestType: Option "Dimension Function","Real World Function","Temporal Aging"; var TestPassed: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after executing quality test.
    /// Use this event to log test results or trigger failure workflows.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterExecuteQualityTest(ProductionOrderNo: Code[20]; TestType: Option "Dimension Function","Real World Function","Temporal Aging"; TestPassed: Boolean; DriftPct: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before generating certification stamp.
    /// Use this event to validate all required tests exist or customize stamp format.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGenerateCertificationStamp(ProductionOrderNo: Code[20]; var CertificationStamp: Text; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after generating certification stamp.
    /// Use this event to register certification in external systems or trigger customer notifications.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGenerateCertificationStamp(ProductionOrderNo: Code[20]; CertificationStamp: Text)
    begin
    end;

    /// <summary>
    /// Raised before recording test with quality drift.
    /// Use this event to validate drift percentage or customize quality grading logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeRecordTestWithDrift(ProductionOrderNo: Code[20]; TestType: Option; DriftPct: Decimal; var QualityGrade: Option; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised when quality test fails.
    /// Use this event to trigger exception handling or schedule retesting.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnQualityTestFailed(ProductionOrderNo: Code[20]; TestType: Option; DriftPct: Decimal; QualityGrade: Option)
    begin
    end;

    /// <summary>
    /// Raised before making quality thresholds configurable.
    /// Use this event to apply item category-specific or work center-specific thresholds.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetQualityThresholds(ItemNo: Code[20]; WorkCenterCode: Code[20]; var PremiumThreshold: Decimal; var StandardThreshold: Decimal; var EconomyThreshold: Decimal; var IsHandled: Boolean)
    begin
    end;

    // ================================================================================================
    // RESOURCES MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before logging material transit.
    /// Use this event to validate transit parameters or check work center operational status.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeLogMaterialTransit(ItemNo: Code[20]; WorkCenterCode: Code[20]; Direction: Enum "Transit Direction"; Quantity: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after logging material transit.
    /// Use this event to update dimensional inventory or trigger reorder workflows.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterLogMaterialTransit(ItemNo: Code[20]; WorkCenterCode: Code[20]; Direction: Enum "Transit Direction"; Quantity: Decimal)
    begin
    end;

    /// <summary>
    /// Raised when volatile material enters dimensional work center.
    /// Use this event to enforce safety protocols or require approval for volatile material usage.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnVolatileMaterialWarning(ItemNo: Code[20]; WorkCenterCode: Code[20]; StabilityRating: Enum "Stability Rating")
    begin
    end;

    /// <summary>
    /// Raised before logging staff transit.
    /// Use this event to validate staff certifications or check max hours constraints.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeLogStaffTransit(ResourceNo: Code[20]; WorkCenterCode: Code[20]; Direction: Enum "Transit Direction"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after logging staff transit.
    /// Use this event to update staff exposure tracking or manage rotation schedules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterLogStaffTransit(ResourceNo: Code[20]; WorkCenterCode: Code[20]; Direction: Enum "Transit Direction")
    begin
    end;

    /// <summary>
    /// Raised before logging equipment transit.
    /// Use this event to validate equipment compatibility with dimensional environment.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeLogEquipmentTransit(FixedAssetNo: Code[20]; WorkCenterCode: Code[20]; Direction: Enum "Transit Direction"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after logging equipment transit.
    /// Use this event to update equipment maintenance schedules based on dimensional aging.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterLogEquipmentTransit(FixedAssetNo: Code[20]; WorkCenterCode: Code[20]; Direction: Enum "Transit Direction")
    begin
    end;

    /// <summary>
    /// Raised before calculating dimensional inventory location.
    /// Use this event to apply custom inventory calculation logic or integrate with external systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetMaterialLocation(ItemNo: Code[20]; WorkCenterCode: Code[20]; var QuantityInDimension: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating dimensional inventory.
    /// Use this event to cache inventory results or update dashboards.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetMaterialLocation(ItemNo: Code[20]; WorkCenterCode: Code[20]; QuantityInDimension: Decimal)
    begin
    end;

    // ================================================================================================
    // SCHEDULING MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before creating temporal schedule.
    /// Use this event to validate schedule parameters or check work center capacity.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCreateSchedule(ProductionOrderNo: Code[20]; WorkCenterCode: Code[20]; DimensionDaysRequired: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after creating temporal schedule.
    /// Use this event to trigger capacity allocation or notify production team.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCreateSchedule(ProductionOrderNo: Code[20]; WorkCenterCode: Code[20]; DimensionDaysRequired: Integer; RealWorldDaysRequired: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before calculating real world days from dimension days.
    /// Use this event to apply custom time conversion logic or handle edge cases.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateRealWorldDays(DimensionDays: Integer; AccelerationRatio: Decimal; var RealWorldDays: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before calculating dimension days from real world deadline.
    /// Use this event to customize feasibility checks or apply buffer time.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateDimensionDays(RealWorldDays: Decimal; AccelerationRatio: Decimal; var DimensionDays: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before calculating staff rotation days.
    /// Use this event to apply custom staff safety rules or adjust max hours per day.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateStaffRotationDays(DimensionDays: Integer; AccelerationRatio: Decimal; MaxHoursPerDay: Integer; var RotationDays: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating staff rotation days.
    /// Use this event to trigger staff scheduling or validate rotation feasibility.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateStaffRotationDays(DimensionDays: Integer; RotationDays: Integer; MaxHoursPerDay: Integer)
    begin
    end;

    /// <summary>
    /// Raised when staff exposure exceeds safe limits.
    /// Use this event to enforce mandatory rotation or alert safety officers.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnStaffExposureWarning(ProductionOrderNo: Code[20]; DimensionDays: Integer; RotationDays: Integer; MaxHoursPerDay: Integer)
    begin
    end;

    /// <summary>
    /// Raised before applying rush order pricing.
    /// Use this event to customize rush multiplier (default 1.5×) or apply approval requirements.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeApplyRushPricing(ProductionOrderNo: Code[20]; var RushMultiplier: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before checking schedule feasibility.
    /// Use this event to validate deadline achievability or suggest alternative work centers.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCheckFeasibility(DeadlineRealDays: Integer; AccelerationRatio: Decimal; var IsFeasible: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised when deadline is not achievable.
    /// Use this event to trigger escalation or suggest production alternatives.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnDeadlineNotAchievable(ProductionOrderNo: Code[20]; RequiredRealDays: Integer; AvailableRealDays: Integer)
    begin
    end;

    /// <summary>
    /// Raised before detecting schedule conflicts.
    /// Use this event to implement custom conflict detection logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCheckScheduleConflict(WorkCenterCode: Code[20]; StartDate: Date; EndDate: Date; var HasConflict: Boolean; var IsHandled: Boolean)
    begin
    end;

    // ================================================================================================
    // STABILITY MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before recording stability observation.
    /// Use this event to validate observation data or integrate with lab systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeRecordStabilityObservation(ItemNo: Code[20]; WorkCenterCode: Code[20]; StabilityRating: Enum "Stability Rating"; AgingRateFactor: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after recording stability observation.
    /// Use this event to trigger degradation alerts or update material recommendations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterRecordStabilityObservation(ItemNo: Code[20]; WorkCenterCode: Code[20]; StabilityRating: Enum "Stability Rating"; AgingRateFactor: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before checking if material is safe for dimension.
    /// Use this event to apply custom safety rules or temporary overrides.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeIsSafeForDimension(ItemNo: Code[20]; WorkCenterCode: Code[20]; var IsSafe: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after determining material safety for dimension.
    /// Use this event to log safety determinations or trigger approval workflows for unsafe materials.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterIsSafeForDimension(ItemNo: Code[20]; WorkCenterCode: Code[20]; IsSafe: Boolean; StabilityRating: Enum "Stability Rating")
    begin
    end;

    /// <summary>
    /// Raised before getting substitute recommendation.
    /// Use this event to implement intelligent substitute selection based on potency and availability.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetSubstituteRecommendation(ItemNo: Code[20]; WorkCenterCode: Code[20]; var SubstituteItemNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after getting substitute recommendation.
    /// Use this event to validate substitute availability or notify procurement.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetSubstituteRecommendation(OriginalItemNo: Code[20]; SubstituteItemNo: Code[20])
    begin
    end;

    /// <summary>
    /// Raised before validating BOM line stability.
    /// Use this event to customize BOM validation rules or apply work center-specific requirements.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCheckBOMLineStability(ProductionBOMNo: Code[20]; WorkCenterCode: Code[20]; var HasUnsafeMaterials: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating BOM line stability.
    /// Use this event to log validation results or prevent production with volatile BOMs.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCheckBOMLineStability(ProductionBOMNo: Code[20]; WorkCenterCode: Code[20]; HasUnsafeMaterials: Boolean)
    begin
    end;

    /// <summary>
    /// Raised when material degradation is detected (aging rate > 1.2×).
    /// Use this event to trigger immediate quality checks or restrict material usage.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnMaterialDegradationDetected(ItemNo: Code[20]; WorkCenterCode: Code[20]; AgingRateFactor: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before calculating real world equivalent aging.
    /// Use this event to apply custom aging models or environmental factors.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateRealWorldEquivalent(DimensionDays: Integer; AgingRateFactor: Decimal; var RealWorldEquivDays: Integer; var IsHandled: Boolean)
    begin
    end;
}
