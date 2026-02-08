namespace Nubimancy.SportsBroadcasting.Integration;

/// <summary>
/// Central integration event publisher for RiniMultiRealmSportsBroadcasting extension.
/// All integration events are defined here to provide a single contract point for dependent extensions.
/// </summary>
codeunit 55799 IntegrationEvents
{
    // ================================================================================================
    // COMMUNICATION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before distributing broadcast message.
    /// Use this event to validate recipients, customize distribution rules, or apply filters.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeDistributeBroadcast(var BroadcastMessage: Record "Broadcast Message"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after distributing broadcast message.
    /// Use this event to log distribution results or trigger follow-up notifications.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterDistributeBroadcast(var BroadcastMessage: Record "Broadcast Message"; DistributionResult: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before sending message to recipient.
    /// Use this event to customize delivery per recipient type or apply channel-specific logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeSendToRecipient(var BroadcastRecipient: Record "Broadcast Recipient"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after sending to recipient.
    /// Use this event to update delivery tracking or retry failed deliveries.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterSendToRecipient(var BroadcastRecipient: Record "Broadcast Recipient"; DeliveryStatus: Enum "Delivery Status")
    begin
    end;

    /// <summary>
    /// Raised before updating broadcast status.
    /// Use this event to customize status calculation logic or apply custom aggregation rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeUpdateBroadcastStatus(var BroadcastMessage: Record "Broadcast Message"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after updating broadcast status.
    /// Use this event to trigger status-based workflows or notifications.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterUpdateBroadcastStatus(var BroadcastMessage: Record "Broadcast Message")
    begin
    end;

    /// <summary>
    /// Raised before adding recipient to broadcast.
    /// Use this event to validate recipient eligibility or enrich recipient data.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeAddRecipient(MessageNo: Code[20]; RecipientType: Enum "Broadcast Recipient Type"; RecipientCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after adding recipient.
    /// Use this event to trigger recipient-specific setup or notifications.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterAddRecipient(var BroadcastRecipient: Record "Broadcast Recipient")
    begin
    end;

    // ================================================================================================
    // NARRATIVE MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before detecting rivalries.
    /// Use this event to apply custom rivalry detection algorithms or thresholds.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeDetectRivalries(var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after detecting rivalries.
    /// Use this event to create promotional content or schedule rivalry matches.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterDetectRivalries(RivalriesDetected: Integer)
    begin
    end;

    /// <summary>
    /// Raised before creating rivalry narrative.
    /// Use this event to customize narrative content or validate rivalry criteria.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCreateRivalryNarrative(Fighter1Code: Code[20]; Fighter2Code: Code[20]; MatchNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after creating rivalry narrative.
    /// Use this event to broadcast narrative announcements or update promotional campaigns.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCreateRivalryNarrative(var SeasonNarrative: Record "Season Narrative")
    begin
    end;

    /// <summary>
    /// Raised before calculating trending score.
    /// Use this event to customize trending algorithm or apply custom weighting factors.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateTrendingScore(var FanEngagementMetric: Record "Fan Engagement Metric"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating trending score.
    /// Use this event to trigger peak event notifications or update promotional priorities.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateTrendingScore(var FanEngagementMetric: Record "Fan Engagement Metric"; TrendingScore: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before processing career milestone.
    /// Use this event to validate milestone criteria or customize milestone types.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeProcessCareerMilestone(FighterCode: Code[20]; MilestoneType: Text[100]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after processing milestone.
    /// Use this event to broadcast milestone announcements or update Hall of Fame entries.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterProcessCareerMilestone(FighterCode: Code[20]; MilestoneType: Text[100]; var SeasonNarrative: Record "Season Narrative")
    begin
    end;

    // ================================================================================================
    // PORTAL MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before optimizing portal capacity.
    /// Use this event to adjust attendance requirements or customize allocation priorities.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeOptimizeCapacity(EventNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after optimizing capacity.
    /// Use this event to notify attendees or update event logistics.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterOptimizeCapacity(EventNo: Code[20]; AllocationResult: Text)
    begin
    end;

    /// <summary>
    /// Raised before creating portal reservation.
    /// Use this event to validate reservation eligibility or apply custom pricing rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCreateReservation(EventNo: Code[20]; AttendeeType: Enum "Attendee Type"; Capacity: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after creating reservation.
    /// Use this event to send confirmation notifications or update availability.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCreateReservation(var PortalReservation: Record "Portal Reservation")
    begin
    end;

    /// <summary>
    /// Raised before calculating reservation cost.
    /// Use this event to apply discounts, surge pricing, or custom cost adjustments.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateReservationCost(var PortalReservation: Record "Portal Reservation"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating cost.
    /// Use this event to apply financial tracking or update budget allocations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateReservationCost(var PortalReservation: Record "Portal Reservation"; TotalCost: Decimal)
    begin
    end;

    // ================================================================================================
    // PROMOTION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before validating promotional campaign.
    /// Use this event to add custom cultural validation rules or city-specific restrictions.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateCampaign(var PromotionalCampaign: Record "Promotional Campaign"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating campaign.
    /// Use this event to log validation results or trigger approval workflows.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterValidateCampaign(var PromotionalCampaign: Record "Promotional Campaign"; ValidationResult: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before validating city cultural rules.
    /// Use this event to customize mourning period checks or cultural calendar validation.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateCityRules(CityCode: Code[10]; StartDate: Date; EndDate: Date; var ValidationResult: Text; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating city rules.
    /// Use this event to override validation results or suggest content modifications.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterValidateCityRules(CityCode: Code[10]; StartDate: Date; EndDate: Date; var ValidationResult: Text)
    begin
    end;

    /// <summary>
    /// Raised before activating campaign.
    /// Use this event to validate activation prerequisites or prepare distribution channels.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeActivateCampaign(var PromotionalCampaign: Record "Promotional Campaign"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after activating campaign.
    /// Use this event to trigger broadcast distribution or update tracking systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterActivateCampaign(var PromotionalCampaign: Record "Promotional Campaign")
    begin
    end;

    // ================================================================================================
    // EVENT FEED MANAGER EVENTS (CROSS-PTE INTEGRATION)
    // ================================================================================================

    /// <summary>
    /// Raised before broadcasting event results.
    /// Use this event to customize result announcements or add highlight generation.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeBroadcastEventResults(EventNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after broadcasting event results.
    /// Use this event to trigger follow-up promotions or update analytics.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterBroadcastEventResults(EventNo: Code[20]; var BroadcastMessage: Record "Broadcast Message")
    begin
    end;

    /// <summary>
    /// Raised before broadcasting bracket update.
    /// Use this event to customize bracket announcement content or add visualization.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeBroadcastBracketUpdate(EventNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after broadcasting bracket update.
    /// Use this event to notify interested parties or update tournament tracking.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterBroadcastBracketUpdate(EventNo: Code[20]; var BroadcastMessage: Record "Broadcast Message")
    begin
    end;

    // ================================================================================================
    // TAVERN NETWORK COORDINATOR EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before coordinating tavern promotion.
    /// Use this event to validate tavern network participation or customize promotion content.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCoordinateTavernPromotion(CampaignNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after coordinating tavern promotion.
    /// Use this event to track tavern engagement or distribute promotional materials.
    /// Integrates with Thorin's Port & Pour (63xxx) tavern network.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCoordinateTavernPromotion(CampaignNo: Code[20]; CoordinationResult: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before recording watch party engagement.
    /// Use this event to validate engagement metrics or apply custom scoring.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeRecordWatchPartyEngagement(TavernCode: Code[20]; EventNo: Code[20]; AttendanceCount: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after recording engagement.
    /// Use this event to update fan engagement metrics or tavern partner tiers.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterRecordWatchPartyEngagement(TavernCode: Code[20]; EventNo: Code[20]; AttendanceCount: Integer)
    begin
    end;

    // ================================================================================================
    // PORTAL SERVICE COORDINATOR EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before requesting portal capacity increase.
    /// Use this event to validate capacity requirements or coordinate with portal mage service.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeRequestPortalCapacityIncrease(ServiceCode: Code[20]; AdditionalCapacity: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after requesting capacity increase.
    /// Use this event to update event logistics or notify stakeholders.
    /// Integrates with Delyra's Portal Travel Services (61xxx).
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterRequestPortalCapacityIncrease(ServiceCode: Code[20]; AdditionalCapacity: Integer; RequestResult: Boolean)
    begin
    end;

    // ================================================================================================
    // GUARD PLACEMENT NEWS GENERATOR EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before generating retirement news.
    /// Use this event to customize retirement announcement content or validate eligibility.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGenerateRetirementNews(FighterCode: Code[20]; YearsOfService: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after generating retirement news.
    /// Use this event to create Hall of Fame entries or broadcast farewell announcements.
    /// Integrates with Fighter Progression Analytics (54xxx) career transitions.
    /// Integrates with Mystical Route Planning (50xxx) guard placement opportunities.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGenerateRetirementNews(FighterCode: Code[20]; YearsOfService: Integer; var SeasonNarrative: Record "Season Narrative")
    begin
    end;

    /// <summary>
    /// Raised before generating guard placement news.
    /// Use this event to customize placement announcement or validate guard role assignment.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGenerateGuardPlacementNews(FighterCode: Code[20]; GuardRole: Text[100]; CaravanRoute: Text[100]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after generating placement news.
    /// Use this event to broadcast placement announcements or update career tracking.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGenerateGuardPlacementNews(FighterCode: Code[20]; GuardRole: Text[100]; CaravanRoute: Text[100])
    begin
    end;
}
