namespace Bran.RoutePlanning;

/// <summary>
/// Central integration event publisher for BranMysticalRoutePlanning extension.
/// All integration events are defined here to provide a single contract point for dependent extensions.
/// </summary>
codeunit 50799 IntegrationEvents
{
    // ================================================================================================
    // ROUTE MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before calculating route segments.
    /// Use this event to inject custom route calculation logic or modify segment inputs.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateRouteSegments(RouteCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating route segments.
    /// Use this event to modify calculated segments or trigger dependent calculations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateRouteSegments(RouteCode: Code[20]; var TotalDifficulty: Decimal; var TotalDistance: Decimal; var TotalTransitTime: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before comparing portal vs traditional route.
    /// Use this event to provide custom comparison logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCompareRoutes(RouteCode: Code[20]; PortalServiceCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after comparing routes.
    /// Use this event to modify comparison results or trigger recommendations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCompareRoutes(RouteCode: Code[20]; PortalServiceCode: Code[20]; var PortalDifficulty: Decimal; var LandDifficulty: Decimal; var RecommendPortal: Boolean)
    begin
    end;

    // ================================================================================================
    // PORTAL MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before creating a portal reservation.
    /// Use this event to validate reservation inputs or set custom defaults.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCreateReservation(PortalServiceCode: Code[20]; ReservationDate: Date; Weight: Decimal; Volume: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after creating a portal reservation.
    /// Use this event to trigger notifications or integrate with external systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCreateReservation(var PortalReservation: Record "Portal Reservation")
    begin
    end;

    /// <summary>
    /// Raised before confirming a reservation.
    /// Use this event to add additional validation or approval workflow.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeConfirmReservation(var PortalReservation: Record "Portal Reservation"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after confirming a reservation.
    /// Use this event to trigger booking confirmations or external integrations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterConfirmReservation(var PortalReservation: Record "Portal Reservation")
    begin
    end;

    /// <summary>
    /// Raised before canceling a reservation.
    /// Use this event to validate cancellation or calculate penalties.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCancelReservation(var PortalReservation: Record "Portal Reservation"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after canceling a reservation.
    /// Use this event to process refunds or update capacity tracking.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCancelReservation(var PortalReservation: Record "Portal Reservation")
    begin
    end;

    /// <summary>
    /// Raised before completing a reservation.
    /// Use this event to validate completion criteria or trigger final processing.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCompleteReservation(var PortalReservation: Record "Portal Reservation"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after completing a reservation.
    /// Use this event to trigger invoicing or update usage statistics.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCompleteReservation(var PortalReservation: Record "Portal Reservation")
    begin
    end;

    /// <summary>
    /// Raised before checking portal availability.
    /// Use this event to provide custom availability logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCheckAvailability(PortalServiceCode: Code[20]; CheckDate: Date; var IsAvailable: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after checking portal availability.
    /// Use this event to modify availability results or add reservation priority logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCheckAvailability(PortalServiceCode: Code[20]; CheckDate: Date; var IsAvailable: Boolean)
    begin
    end;

    // ================================================================================================
    // TRACKING MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before logging a tracking event.
    /// Use this event to validate event data or add custom event types.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeLogTrackingEvent(DocumentNo: Code[20]; EventType: Enum "Tracking Event Type"; Description: Text[250]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after logging a tracking event.
    /// Use this event to trigger notifications or update external tracking systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterLogTrackingEvent(var TrackingEvent: Record "Tracking Event")
    begin
    end;

    // ================================================================================================
    // GEOGRAPHIC MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before calculating geographic difficulty score.
    /// Use this event to provide custom difficulty calculation or override challenge types.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateDifficultyScore(ChallengeType: Enum "Geographic Challenge Type"; RouteCode: Code[20]; var DifficultyScore: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating geographic difficulty score.
    /// Use this event to modify calculated scores or apply custom adjustments.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateDifficultyScore(ChallengeType: Enum "Geographic Challenge Type"; RouteCode: Code[20]; var DifficultyScore: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before converting score to difficulty level.
    /// Use this event to apply custom thresholds or level mappings.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeScoreToDifficultyLevel(DifficultyScore: Decimal; var DifficultyLevel: Enum "Difficulty Level"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after converting score to difficulty level.
    /// Use this event to validate or override level assignments.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterScoreToDifficultyLevel(DifficultyScore: Decimal; var DifficultyLevel: Enum "Difficulty Level")
    begin
    end;

    /// <summary>
    /// Raised before getting cost multiplier for difficulty.
    /// Use this event to provide custom cost calculation logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetCostMultiplier(DifficultyLevel: Enum "Difficulty Level"; var Multiplier: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after getting cost multiplier.
    /// Use this event to adjust multipliers based on business rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetCostMultiplier(DifficultyLevel: Enum "Difficulty Level"; var Multiplier: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before getting transit time factor.
    /// Use this event to provide custom time calculation logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetTransitTimeFactor(DifficultyLevel: Enum "Difficulty Level"; var Factor: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after getting transit time factor.
    /// Use this event to adjust time factors based on business rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetTransitTimeFactor(DifficultyLevel: Enum "Difficulty Level"; var Factor: Decimal)
    begin
    end;

    /// <summary>
    /// Raised before calculating lunar danger multiplier.
    /// Use this event to customize lunar phase effects on route danger.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetLunarDangerMultiplier(TargetDate: Date; var DangerMultiplier: Decimal; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating lunar danger multiplier.
    /// Use this event to modify danger calculations or add custom moon type effects.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetLunarDangerMultiplier(TargetDate: Date; var DangerMultiplier: Decimal)
    begin
    end;
}
