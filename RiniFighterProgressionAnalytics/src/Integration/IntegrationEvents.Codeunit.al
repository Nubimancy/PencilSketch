namespace Rini.FighterProgression.Integration;

/// <summary>
/// Central integration event publisher for RiniFighterProgressionAnalytics extension.
/// All integration events are defined here to provide a single contract point for dependent extensions.
/// </summary>
codeunit 54799 IntegrationEvents
{
    // ================================================================================================
    // FIGHTER PROFILE MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before validating career stage transition.
    /// Use this event to apply custom career progression rules or validate prerequisites.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateCareerStage(FighterCode: Code[20]; NewStage: Enum "Career Stage"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after career stage changes.
    /// Use this event to trigger career transition workflows or notifications.
    /// Sports Broadcasting (55xxx) subscribes to this event for career milestone announcements.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCareerStageChanged(FighterCode: Code[20]; OldStage: Enum "Career Stage"; NewStage: Enum "Career Stage")
    begin
    end;

    /// <summary>
    /// Raised before validating clearance status.
    /// Use this event to apply custom medical clearance rules or checks.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateClearanceStatus(FighterCode: Code[20]; NewStatus: Enum "Clearance Status"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after clearance status changes.
    /// Use this event to update match eligibility or notify scheduling systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterClearanceStatusChanged(FighterCode: Code[20]; OldStatus: Enum "Clearance Status"; NewStatus: Enum "Clearance Status")
    begin
    end;

    // ================================================================================================
    // HEALTH/INJURY MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before recording injury.
    /// Use this event to validate injury data or apply custom severity classification.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeRecordInjury(FighterCode: Code[20]; InjuryType: Text[50]; Severity: Enum "Injury Severity"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after recording injury.
    /// Use this event to update clearance status, notify medical staff, or trigger safety protocols.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterRecordInjury(var InjuryRecord: Record "Injury Record")
    begin
    end;

    /// <summary>
    /// Raised before detecting injury pattern.
    /// Use this event to apply custom pattern detection algorithms or thresholds.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeDetectInjuryPattern(FighterCode: Code[20]; BodyRegion: Text[50]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after detecting injury pattern.
    /// Use this event to trigger medical intervention, restrict arena access, or notify management.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterDetectInjuryPattern(FighterCode: Code[20]; BodyRegion: Text[50]; PatternDetected: Boolean; PatternCount: Integer)
    begin
    end;

    /// <summary>
    /// Raised before issuing medical clearance.
    /// Use this event to validate clearance criteria or require additional checks.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeIssueMedicalClearance(FighterCode: Code[20]; InjuryRecordNo: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after issuing medical clearance.
    /// Use this event to update match eligibility or notify scheduling systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterIssueMedicalClearance(var MedicalClearance: Record "Medical Clearance")
    begin
    end;

    // ================================================================================================
    // MENTORSHIP MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before calculating mentorship matching score.
    /// Use this event to apply custom matching algorithms or weighting factors.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateMatchingScore(MentorCode: Code[20]; MenteeCode: Code[20]; var MatchingScore: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating mentorship matching score.
    /// Use this event to log matching results or apply additional scoring adjustments.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateMatchingScore(MentorCode: Code[20]; MenteeCode: Code[20]; var MatchingScore: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before assigning mentor to mentee.
    /// Use this event to validate assignment eligibility or check mentor capacity.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeAssignMentor(MentorCode: Code[20]; MenteeCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after assigning mentor.
    /// Use this event to notify participants or initialize mentorship programs.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterAssignMentor(var MentorshipAssignment: Record "Mentorship Assignment")
    begin
    end;

    /// <summary>
    /// Raised before calculating mentorship effectiveness.
    /// Use this event to apply custom effectiveness metrics or evaluation criteria.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateEffectiveness(AssignmentNo: Integer; var Effectiveness: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating effectiveness.
    /// Use this event to update mentor rankings or trigger performance reviews.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateEffectiveness(var MentorshipAssignment: Record "Mentorship Assignment"; Effectiveness: Decimal)
    begin
    end;

    // ================================================================================================
    // PERFORMANCE ANALYTICS MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before normalizing fighter performance.
    /// Use this event to apply custom normalization algorithms or arena difficulty factors.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeNormalizeFighterPerformance(FighterCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after normalizing performance.
    /// Use this event to update fighter rankings or trigger analytics dashboards.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterNormalizeFighterPerformance(FighterCode: Code[20]; NormalizedScore: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before calculating normalized score.
    /// Use this event to customize arena difficulty factors or opponent strength calculations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateNormalizedScore(MatchNo: Code[20]; RawScore: Decimal; var NormalizedScore: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating normalized score.
    /// Use this event to log calculations or update performance metrics.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateNormalizedScore(MatchNo: Code[20]; RawScore: Decimal; NormalizedScore: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before detecting rivalry between fighters.
    /// Use this event to apply custom rivalry detection criteria or thresholds.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeDetectRivalry(Fighter1Code: Code[20]; Fighter2Code: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after detecting rivalry.
    /// Use this event to create narrative content or schedule rivalry matches.
    /// Sports Broadcasting (55xxx) subscribes to this event for rivalry storylines.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterDetectRivalry(Fighter1Code: Code[20]; Fighter2Code: Code[20]; RivalryDetected: Boolean)
    begin
    end;

    // ================================================================================================
    // SKILL TRANSLATION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before analyzing arena compatibility.
    /// Use this event to apply custom compatibility algorithms or skill translation rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeAnalyzeArenaCompatibility(FighterCode: Code[20]; TargetArenaType: Text[50]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after analyzing arena compatibility.
    /// Use this event to recommend training programs or suggest arena assignments.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterAnalyzeArenaCompatibility(FighterCode: Code[20]; TargetArenaType: Text[50]; CompatibilityResult: Text)
    begin
    end;

    /// <summary>
    /// Raised before recommending skill level progression.
    /// Use this event to apply custom progression thresholds or qualification criteria.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeRecommendSkillLevel(FighterCode: Code[20]; SkillCode: Code[20]; var RecommendedLevel: Enum "Skill Level"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after recommending skill level.
    /// Use this event to update fighter profiles or trigger training recommendations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterRecommendSkillLevel(FighterCode: Code[20]; SkillCode: Code[20]; RecommendedLevel: Enum "Skill Level")
    begin
    end;

    // ================================================================================================
    // CAREER TRANSITION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before evaluating career transition readiness.
    /// Use this event to apply custom evaluation criteria or weighting factors.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeEvaluateReadiness(FighterCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after evaluating readiness.
    /// Use this event to create transition plans or notify career counselors.
    /// Sports Broadcasting (55xxx) subscribes to this event for retirement announcements.
    /// Mystical Route Planning (50xxx) subscribes to this event for guard placement opportunities.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterEvaluateReadiness(var CareerTransitionPlan: Record "Career Transition Plan"; ReadinessScore: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before calculating placement matching score.
    /// Use this event to customize matching algorithms for guard/trainer roles.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculatePlacementMatch(FighterCode: Code[20]; OpportunityNo: Integer; var MatchScore: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating placement match.
    /// Use this event to rank opportunities or trigger placement recommendations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculatePlacementMatch(FighterCode: Code[20]; OpportunityNo: Integer; MatchScore: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before determining career transition recommendation.
    /// Use this event to apply custom recommendation logic or role suitability rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeDetermineRecommendation(FighterCode: Code[20]; ReadinessScore: Decimal; var Recommendation: Text; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after determining recommendation.
    /// Use this event to notify stakeholders or create placement opportunities.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterDetermineRecommendation(FighterCode: Code[20]; ReadinessScore: Decimal; Recommendation: Text)
    begin
    end;
}
