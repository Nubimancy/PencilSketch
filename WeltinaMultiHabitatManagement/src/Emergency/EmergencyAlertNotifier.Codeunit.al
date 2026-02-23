namespace Nubimancy.MultiHabitat.Emergency;

using Nubimancy.MultiHabitat.Warden;

/// <summary>
/// Triggered when a warden mission with MissionType = EmergencyResponse is created.
/// Reads the applicable EmergencyResponseProtocol for the mission's incident context,
/// logs an EmergencyAlertLog entry, and dispatches notifications to the escalation chain.
/// This ensures emergency warden responses have formally defined SLAs and automatic
/// escalation rather than relying on manual communication.
/// </summary>
codeunit 58005 EmergencyAlertNotifier
{
    /// <summary>
    /// Main entry point. Call this from the WardenMission table OnInsert trigger (or an
    /// event subscriber) whenever a new mission with MissionType::EmergencyResponse is inserted.
    /// </summary>
    procedure NotifyEmergencyMission(var WardenMission: Record "Warden Mission")
    var
        Protocol: Record "Emergency Response Protocol";
    begin
        if WardenMission.MissionType <> WardenMission.MissionType::EmergencyResponse then
            exit;

        if not FindProtocol(WardenMission.CollectionTarget, Protocol) then begin
            // If no specific protocol matches, use any active protocol as fallback
            Protocol.SetRange(Active, true);
            if not Protocol.FindFirst() then
                exit;
        end;

        DispatchAlert(WardenMission, Protocol);
    end;

    /// <summary>
    /// Attempts to find an active EmergencyResponseProtocol matching the incident type
    /// derived from the mission's collection target (which carries the incident keyword
    /// for emergency missions).
    /// Returns true if a matching protocol was found, false otherwise.
    /// </summary>
    local procedure FindProtocol(IncidentType: Text[100]; var Protocol: Record "Emergency Response Protocol"): Boolean
    begin
        Protocol.SetRange(Active, true);
        Protocol.SetFilter(IncidentType, '@*' + IncidentType + '*');
        exit(Protocol.FindFirst());
    end;

    /// <summary>
    /// Creates an EmergencyAlertLog record and fires the OnEmergencyAlertDispatched
    /// integration event so downstream subscribers (e.g., notification systems) can
    /// deliver the actual notification via their own channel.
    /// </summary>
    local procedure DispatchAlert(var WardenMission: Record "Warden Mission"; var Protocol: Record "Emergency Response Protocol")
    var
        AlertLog: Record "Emergency Alert Log";
        AlertNo: Code[20];
    begin
        AlertNo := GenerateAlertNo();

        AlertLog.Init();
        AlertLog."Alert No." := AlertNo;
        AlertLog."Mission No." := WardenMission.MissionNo.;
        AlertLog."Protocol No." := Protocol.ProtocolNo.;
        AlertLog."Alert Sent Date/Time" := CurrentDateTime();
        AlertLog.Recipients := BuildRecipientList(Protocol);
        AlertLog."Notification Method" := Protocol.NotificationMethod;
        AlertLog."Incident Type" := Protocol.IncidentType;
        AlertLog."SLA Hours" := Protocol.SLAHours;
        AlertLog.Acknowledged := false;
        AlertLog.Insert(true);

        OnEmergencyAlertDispatched(AlertLog, Protocol, WardenMission);
    end;

    local procedure BuildRecipientList(var Protocol: Record "Emergency Response Protocol"): Text[250]
    var
        Recipients: Text[250];
    begin
        Recipients := Protocol.EscalationLevel1;
        if Protocol.EscalationLevel2 <> '' then
            Recipients += '; ' + Protocol.EscalationLevel2;
        if Protocol.EscalationLevel3 <> '' then
            Recipients += '; ' + Protocol.EscalationLevel3;
        exit(Recipients);
    end;

    local procedure GenerateAlertNo(): Code[20]
    var
        AlertLog: Record "Emergency Alert Log";
    begin
        AlertLog.SetCurrentKey("Alert No.");
        if AlertLog.FindLast() then
            exit(IncStr(AlertLog."Alert No."));
        exit('EMRG-000001');
    end;

    /// <summary>
    /// Integration event raised after an emergency alert log entry is created.
    /// Subscribe to this event in notification codeunits to deliver actual alerts
    /// via magical scroll, rune beacon, portal message, or other notification channels.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnEmergencyAlertDispatched(var EmergencyAlertLog: Record "Emergency Alert Log"; var Protocol: Record "Emergency Response Protocol"; var WardenMission: Record "Warden Mission")
    begin
    end;
}
