namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;
using Nubimancy.CommunityEvent.Transport;
using Nubimancy.CommunityEvent.Setup;
using Thorin.EventOrchestration;

codeunit 64002 ConvoyCoordinationEngine
{
    /// <summary>
    /// Aligns Port & Pour deliveries with Bran's Caravan routes for efficiency.
    /// Convoy coordination rules: minimum shared route length, safety requirements, scheduling alignment.
    /// </summary>
    procedure ProposeNewConvoy()
    var
        NewConvoyProposedMsg: Label 'New convoy %1 proposed for departure on %2.', Comment = '%1 = Convoy No., %2 = Departure Date';
    var
        ConvoySchedule: Record "Shared Convoy Schedule";
        ConvoyNo: Code[20];
    begin
        // Generate convoy number
        ConvoyNo := 'CONVOY-' + Format(CurrentDateTime, 0, '<Year4><Month,2><Day,2><Hours24,2><Minutes,2>');

        // Create new convoy proposal
        ConvoySchedule.Init();
        ConvoySchedule."Convoy No." := ConvoyNo;
        ConvoySchedule.Description := 'Proposed Shared Convoy';
        ConvoySchedule.Status := ConvoySchedule.Status::Proposed;
        ConvoySchedule."Departure Date" := CalcDate(StrSubstNo('<+%1D>', GetConvoyProposalLeadDays()), Today);
        ConvoySchedule."Shared Security Level" := ConvoySchedule."Shared Security Level"::Medium;
        ConvoySchedule.Insert(true);

        Message(NewConvoyProposedMsg, ConvoyNo, ConvoySchedule."Departure Date");
        Page.Run(Page::"Shared Convoy Coordinator", ConvoySchedule);
    end;

    /// <summary>
    /// Identifies opportunities for shared convoys based on overlapping routes and schedules.
    /// </summary>
    procedure IdentifySharedConvoyOpportunities()
    var
        ConvoySchedule: Record "Shared Convoy Schedule";
        IntEvents: Codeunit IntegrationEvents;
        OpportunityCount: Integer;
        HeroBusinessCodes: List of [Code[20]];
        ConvoyNo: Code[20];
        ParticipantCount: Integer;
        IsHandled: Boolean;
        ConvoyOpportunitiesFoundMsg: Label 'Found %1 shared convoy opportunities. Review proposals in Convoy Coordinator.', Comment = '%1 = Opportunity Count';
    begin
        OpportunityCount := 0;

        // In production, this would analyze:
        // - Thorin's pending transfer orders
        // - Bran's caravan schedules
        // - Overlapping routes (minimum shared route length requirement)
        // - Compatible timing windows (scheduling alignment)
        // - Safety requirements and threat assessments

        ConvoyNo := 'CONVOY-001';
        HeroBusinessCodes.Add('THORIN');
        HeroBusinessCodes.Add('BRAN');
        IntEvents.OnBeforeCoordinateConvoy(ConvoyNo, HeroBusinessCodes, IsHandled);
        if not IsHandled then begin
            // Coordination logic would go here
            ParticipantCount := HeroBusinessCodes.Count;
            IntEvents.OnAfterCoordinateConvoy(ConvoyNo, ConvoyNo, ParticipantCount);
        end;

        Message(ConvoyOpportunitiesFoundMsg, OpportunityCount);
    end;

    /// <summary>
    /// Assigns Alebound Courier and Caravan Captain to a confirmed convoy.
    /// Cross-guild coordination for shared routes.
    /// </summary>
    procedure AssignGuildMembers(ConvoySchedule: Record "Shared Convoy Schedule")
    var
        GuildAssignment: Record "Cross-Guild Assignment";
        AssignmentNo: Code[20];
        ConvoyErrInfo: ErrorInfo;
        ConvoyMustBeConfirmedErr: Label 'Convoy %1 must be confirmed before assigning guild members.', Comment = '%1 = Convoy No.';
        GuildMembersAssignedMsg: Label 'Guild members assigned to convoy %1: Courier=%2, Captain=%3', Comment = '%1 = Convoy No., %2 = Courier Name, %3 = Captain Name';
    begin
        if ConvoySchedule.Status <> ConvoySchedule.Status::Confirmed then begin
            ConvoyErrInfo.Title := 'Convoy Must Be Confirmed';
            ConvoyErrInfo.Message := StrSubstNo(ConvoyMustBeConfirmedErr, ConvoySchedule."Convoy No.");
            ConvoyErrInfo.AddNavigationAction('View Event');
            ConvoyErrInfo.AddAction('Edit Contract', Codeunit::"Convoy Coordination Engine", 'AssignGuildMembers');
            Error(ConvoyErrInfo);
        end;

        // Generate assignment number
        AssignmentNo := 'ASSIGN-' + ConvoySchedule."Convoy No.";

        // Create guild assignment
        GuildAssignment.Init();
        GuildAssignment."Assignment No." := AssignmentNo;
        GuildAssignment."Convoy No." := ConvoySchedule."Convoy No.";
        GuildAssignment."Assignment Date" := Today;
        // In production, would select optimal courier and captain based on:
        // - Territory expertise
        // - Past performance ratings
        // - Current workload
        // - Threat level requirements
        GuildAssignment."Alebound Courier Code" := 'COURIER-001';
        GuildAssignment."Alebound Courier Name" := 'Thora Swiftbarrel';
        GuildAssignment."Caravan Captain Code" := 'CAPTAIN-001';
        GuildAssignment."Caravan Captain Name" := 'Roderic Ironpath';
        GuildAssignment."Route Segment" := 'Hub A to Mountain Fortress';
        GuildAssignment.Insert(true);

        Message(GuildMembersAssignedMsg,
            ConvoySchedule."Convoy No.",
            GuildAssignment."Alebound Courier Name",
            GuildAssignment."Caravan Captain Name");
    end;

    /// <summary>
    /// Updates threat assessment for convoy based on Bran's route intelligence.
    /// Joint route intelligence: Bran's threat data + Thorin's delivery schedules.
    /// </summary>
    procedure UpdateThreatAssessment(var ConvoySchedule: Record "Shared Convoy Schedule"; ThreatLevel: Text[250])
    var
        ThreatAssessmentUpdatedMsg: Label 'Threat assessment updated for convoy %1: %2', Comment = '%1 = Convoy No., %2 = Threat Level';
    begin
        ConvoySchedule."Threat Assessment" := ThreatLevel;

        // Adjust security level based on threat
        if StrPos(ThreatLevel, 'HIGH') > 0 then
            ConvoySchedule."Shared Security Level" := ConvoySchedule."Shared Security Level"::"Very High"
        else if StrPos(ThreatLevel, 'MODERATE') > 0 then
            ConvoySchedule."Shared Security Level" := ConvoySchedule."Shared Security Level"::High
        else
            ConvoySchedule."Shared Security Level" := ConvoySchedule."Shared Security Level"::Medium;

        ConvoySchedule.Modify(true);

        Message(ThreatAssessmentUpdatedMsg, ConvoySchedule."Convoy No.", ThreatLevel);
    end;

    local procedure GetConvoyProposalLeadDays(): Integer
    var
        EventOrchestrationSetup: Record "Event Orchestration Setup";
    begin
        EventOrchestrationSetup.GetRecordOnce();
        exit(EventOrchestrationSetup."Convoy Proposal Lead Days");
    end;
}
