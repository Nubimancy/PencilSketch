namespace Nubimancy.Exhibition;

/// <summary>
/// Central integration event publisher for NimbusExhibition extension.
/// All integration events are defined here to provide a single contract point for dependent extensions.
/// </summary>
codeunit 82799 IntegrationEvents
{
    // ================================================================================================
    // CRM MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before calculating relationship tier for a contact.
    /// Use this event to provide custom tier calculation logic based on events and donations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculateRelationshipTier(ContactNo: Code[20]; EventCount: Integer; TotalDonations: Decimal; var TierResult: Text[50]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating relationship tier for a contact.
    /// Use this event to adjust tier results or trigger tier change notifications.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculateRelationshipTier(ContactNo: Code[20]; EventCount: Integer; TotalDonations: Decimal; var TierResult: Text[50])
    begin
    end;

    /// <summary>
    /// Raised before updating patron classification on a contact.
    /// Use this event to validate patron data or customize classification logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeUpdatePatronClassification(ContactNo: Code[20]; RelationshipTier: Text[50]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after updating patron classification on a contact.
    /// Use this event to trigger patron communications or update related records.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterUpdatePatronClassification(var Contact: Record Contact; OldClassification: Text[50])
    begin
    end;

    // ================================================================================================
    // EVENT MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before confirming a registration for an event.
    /// Use this event to add custom validation or prevent confirmation based on business rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeConfirmRegistration(RegistrationEntryNo: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after confirming a registration for an event.
    /// Use this event to send confirmation emails, update capacity, or trigger workflows.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterConfirmRegistration(var RegistrationEntry: Record "Registration Entry")
    begin
    end;

    /// <summary>
    /// Raised before updating event status.
    /// Use this event to validate status transitions or enforce business rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeUpdateEventStatus(EventNo: Code[20]; CurrentStatus: Enum "Event Status"; NewStatus: Enum "Event Status"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after updating event status.
    /// Use this event to trigger status-based workflows or send notifications.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterUpdateEventStatus(var EventHeader: Record "Event Header"; OldStatus: Enum "Event Status")
    begin
    end;

    /// <summary>
    /// Raised before processing a registration entry.
    /// Use this event to add custom registration validation or prevent processing.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeProcessRegistration(EventNo: Code[20]; ContactNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after processing a registration entry.
    /// Use this event to create follow-up tasks, send welcome emails, or integrate with external systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterProcessRegistration(var RegistrationEntry: Record "Registration Entry")
    begin
    end;

    // ================================================================================================
    // EDUCATION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before enrolling a participant in a program session.
    /// Use this event to validate eligibility, check prerequisites, or customize enrollment logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeEnrollParticipant(SessionEntryNo: Integer; ContactNo: Code[20]; ParticipantName: Text[100]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after enrolling a participant in a program session.
    /// Use this event to send enrollment confirmations, create course materials, or update attendance records.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterEnrollParticipant(var ProgramEnrollment: Record "Program Enrollment")
    begin
    end;

    /// <summary>
    /// Raised before completing a program session.
    /// Use this event to validate completion criteria or prevent premature completion.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCompleteSession(SessionEntryNo: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after completing a program session.
    /// Use this event to issue certificates, update participant records, or trigger evaluations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCompleteSession(var ProgramSession: Record "Program Session")
    begin
    end;

    // ================================================================================================
    // FACILITY MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before checking for resource booking conflicts.
    /// Use this event to provide custom conflict detection logic or apply exception rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCheckBookingConflict(ResourceNo: Code[20]; StartDate: Date; EndDate: Date; var HasConflict: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after checking for resource booking conflicts.
    /// Use this event to log conflict checks or override conflict detection results.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCheckBookingConflict(ResourceNo: Code[20]; StartDate: Date; EndDate: Date; var HasConflict: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before booking a resource for an event.
    /// Use this event to validate booking data, check permissions, or customize booking logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeBookResource(EventNo: Code[20]; ResourceNo: Code[20]; StartDate: Date; EndDate: Date; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after booking a resource for an event.
    /// Use this event to send booking confirmations, update resource calendars, or integrate with external systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterBookResource(var EventScheduleEntry: Record "Event Schedule Entry")
    begin
    end;

    // ================================================================================================
    // PROJECT MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before updating milestone status.
    /// Use this event to validate status changes or enforce milestone dependencies.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeUpdateMilestoneStatus(MilestoneEntryNo: Integer; NewStatus: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after updating milestone status.
    /// Use this event to trigger milestone-based workflows, send notifications, or update project status.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterUpdateMilestoneStatus(var ProjectMilestone: Record "Project Milestone"; OldStatus: Integer)
    begin
    end;

    /// <summary>
    /// Raised before getting the next pending milestone for a project.
    /// Use this event to customize milestone selection logic or apply prioritization rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetNextMilestone(JobNo: Code[20]; var MilestoneEntryNo: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after getting the next pending milestone for a project.
    /// Use this event to log milestone progression or trigger reminders.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetNextMilestone(JobNo: Code[20]; var MilestoneEntryNo: Integer)
    begin
    end;

    /// <summary>
    /// Raised before checking if a project is on track.
    /// Use this event to provide custom project health calculation logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeIsProjectOnTrack(JobNo: Code[20]; var IsOnTrack: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after checking if a project is on track.
    /// Use this event to trigger project health alerts or update dashboards.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterIsProjectOnTrack(JobNo: Code[20]; var IsOnTrack: Boolean)
    begin
    end;

    // ================================================================================================
    // SETUP MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before modifying Exhibition Setup record.
    /// Use this event to validate configuration changes or prevent invalid settings.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyExhibitionSetup(var ExhibitionSetup: Record "Exhibition Setup"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after modifying Exhibition Setup record.
    /// Use this event to clear caches, recalculate values, or trigger dependent reconfiguration.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterModifyExhibitionSetup(var ExhibitionSetup: Record "Exhibition Setup")
    begin
    end;
}
