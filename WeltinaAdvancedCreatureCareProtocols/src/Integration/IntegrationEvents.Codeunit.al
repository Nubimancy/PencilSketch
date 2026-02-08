namespace Weltina.CreatureCare;

/// <summary>
/// Central integration event publisher for WeltinaAdvancedCreatureCareProtocols extension.
/// All integration events are defined here to provide a single contract point for dependent extensions.
/// </summary>
codeunit 56799 IntegrationEvents
{
    // ================================================================================================
    // INTEGRATION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before validating an enclosure assignment for species compatibility.
    /// Use this event to inject custom validation logic before standard compatibility checks.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateEnclosureAssignment(ResourceNo: Code[20]; EnclosureSpeciesCodes: Text[250]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating an enclosure assignment.
    /// Use this event to add custom post-validation actions or logging.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterValidateEnclosureAssignment(ResourceNo: Code[20]; EnclosureSpeciesCodes: Text[250]; IsValid: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before checking species compatibility.
    /// Use this event to override or augment compatibility checks.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCheckCompatibility(SpeciesA: Code[20]; SpeciesB: Code[20]; var IsCompatible: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after checking species compatibility.
    /// Use this event to modify compatibility results or add logging.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCheckCompatibility(SpeciesA: Code[20]; SpeciesB: Code[20]; var IsCompatible: Boolean)
    begin
    end;

    /// <summary>
    /// Raised when an enclosure assignment has been successfully validated.
    /// Use this event to update related records or trigger workflows.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnEnclosureAssignmentValidated(ResourceNo: Code[20]; EnclosureId: Code[20]; SpeciesCodes: Text[250])
    begin
    end;

    /// <summary>
    /// Raised before determining if harvesting is allowed for a species.
    /// Use this event to inject regional rules or seasonal restrictions.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeIsHarvestingAllowed(SpeciesCode: Code[20]; var IsAllowed: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after determining if harvesting is allowed.
    /// Use this event to log harvest eligibility checks for compliance.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterIsHarvestingAllowed(SpeciesCode: Code[20]; var IsAllowed: Boolean)
    begin
    end;

    /// <summary>
    /// Raised when a harvesting quota is requested for conservation management.
    /// Use this event to calculate quotas based on custom population data.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnHarvestingQuotaRequested(SpeciesCode: Code[20]; var AllowedQuota: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before getting species health summary.
    /// Use this event to provide custom health aggregation logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetSpeciesHealthSummary(SpeciesCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after getting species health summary.
    /// Use this event to augment health summary data.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetSpeciesHealthSummary(SpeciesCode: Code[20]; HealthyCount: Integer; InjuredCount: Integer; SickCount: Integer)
    begin
    end;

    // ================================================================================================
    // BREEDING MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before validating a breeding pair.
    /// Use this event to inject custom breeding eligibility rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateBreedingPair(ParentANo: Code[20]; ParentBNo: Code[20]; SpeciesCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating a breeding pair.
    /// Use this event to log validation results or trigger notifications.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterValidateBreedingPair(ParentANo: Code[20]; ParentBNo: Code[20]; SpeciesCode: Code[20]; IsValid: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before calculating genetic diversity score.
    /// Use this event to provide custom diversity calculation algorithms.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateGeneticDiversity(ParentANo: Code[20]; ParentBNo: Code[20]; var DiversityScore: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating genetic diversity score.
    /// Use this event to adjust or validate diversity calculations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateGeneticDiversity(ParentANo: Code[20]; ParentBNo: Code[20]; var DiversityScore: Decimal)
    begin
    end;

    /// <summary>
    /// Raised when breeding pair validation rules are checked.
    /// Use this event to add species-specific or facility-specific validation rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnValidateBreedingPairRules(ParentANo: Code[20]; ParentBNo: Code[20]; SpeciesCode: Code[20]; var IsValid: Boolean)
    begin
    end;

    // ================================================================================================
    // TRACKING MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised after a lifecycle stage transition occurs.
    /// Use this event to trigger care requirement updates or notifications.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnLifecycleStageTransition(var Resource: Record Resource; OldStage: Enum "Lifecycle Stage"; NewStage: Enum "Lifecycle Stage")
    begin
    end;

    /// <summary>
    /// Raised after inserting a health log entry.
    /// Use this event to trigger alerts or integrate with veterinary systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterInsertHealthLog(var CreatureHealthLog: Record "Creature Health Log")
    begin
    end;

    /// <summary>
    /// Raised after inserting a behavioral log entry.
    /// Use this event to detect behavioral patterns or trigger interventions.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterInsertBehavioralLog(var CreatureBehavioralLog: Record "Creature Behavioral Log")
    begin
    end;

    /// <summary>
    /// Raised when breeding eligibility status changes.
    /// Use this event to notify breeding management systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBreedingEligibilityChange(var Resource: Record Resource; WasEligible: Boolean)
    begin
    end;

    // ================================================================================================
    // SPECIES MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before validating temperature range in species profile.
    /// Use this event to add custom climate validation logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateTemperatureRange(var SpeciesProfile: Record "Species Profile"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before validating breeding eligibility parameters.
    /// Use this event to add custom breeding requirement checks.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateBreedingEligibility(var SpeciesProfile: Record "Species Profile"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after inserting a species profile.
    /// Use this event to create default lifecycle stages or compatibility rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterInsertSpeciesProfile(var SpeciesProfile: Record "Species Profile")
    begin
    end;

    /// <summary>
    /// Raised after modifying a species profile.
    /// Use this event to update dependent creature records or recalculate care requirements.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterModifySpeciesProfile(var SpeciesProfile: Record "Species Profile"; var xSpeciesProfile: Record "Species Profile")
    begin
    end;

    /// <summary>
    /// Raised before deleting a species profile.
    /// Use this event to validate no creatures exist or provide cascade options.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeDeleteSpeciesProfile(var SpeciesProfile: Record "Species Profile"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating compatibility rating for species pair.
    /// Use this event to override or augment compatibility assessments.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateCompatibilityRating(SpeciesCodeA: Code[20]; SpeciesCodeB: Code[20]; var CompatibilityRating: Enum "Compatibility Rating"; var IsHandled: Boolean)
    begin
    end;

    // ================================================================================================
    // VETERINARY MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before validating a feeding record.
    /// Use this event to add custom dietary validation or feeding schedule checks.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateFeedingRecord(var FeedingRecord: Record "Feeding Record"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating feeding cost.
    /// Use this event to adjust costs based on special diets or supplements.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateFeedingCost(var FeedingRecord: Record "Feeding Record"; var Cost: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before creating a feeding record.
    /// Use this event to set defaults or validate inventory availability.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCreateFeedingRecord(var FeedingRecord: Record "Feeding Record")
    begin
    end;

    /// <summary>
    /// Raised when a recurring health condition is detected across a species population.
    /// Use this event to trigger alerts or veterinary reviews.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnRecurringConditionDetected(SpeciesCode: Code[20]; ConditionName: Text[100])
    begin
    end;

    /// <summary>
    /// Raised when a lunar-health correlation pattern is detected.
    /// Use this event to adjust care protocols during lunar phases.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnLunarHealthCorrelationDetected(SpeciesCode: Code[20]; MoonName: Text[50]; LunarPhase: Text[50])
    begin
    end;

    /// <summary>
    /// Raised when seasonal health patterns are detected.
    /// Use this event to prepare for seasonal health challenges.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnSeasonalPatternDetected(SpeciesCode: Code[20]; SeasonIndicator: Text[50])
    begin
    end;
}
