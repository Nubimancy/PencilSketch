namespace Nubimancy.MultiHabitat.Emergency;

using Nubimancy.MultiHabitat.Warden;

/// <summary>
/// Subscribes to EmergencyAlertNotifier.OnEmergencyAlertDispatched and delivers
/// a scroll message to the active BC session. This is the concrete notification
/// channel: the Notifier creates the audit log and fires the integration event;
/// this subscriber is responsible for the actual user-visible alert message.
/// </summary>
codeunit 58034 EmergencyAlertDelivery
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::EmergencyAlertNotifier, 'OnEmergencyAlertDispatched', '', false, false)]
    local procedure HandleEmergencyAlertDispatched(
        var EmergencyAlertLog: Record EmergencyAlertLog;
        var Protocol: Record EmergencyResponseProtocol;
        var WardenMission: Record WardenMission)
    begin
        DeliverScrollMessage(EmergencyAlertLog, WardenMission);
    end;

    /// <summary>
    /// Builds an alert message from the log and mission data and displays it via
    /// the standard BC Message() call. In a production environment this could be
    /// replaced with or supplemented by email, rune beacon, or portal notification.
    /// </summary>
    local procedure DeliverScrollMessage(
        var EmergencyAlertLog: Record EmergencyAlertLog;
        var WardenMission: Record WardenMission)
    var
        ContentBuilder: TextBuilder;
    begin
        ContentBuilder.AppendLine('=== EMERGENCY ALERT ===');
        ContentBuilder.Append('Alert: ');
        ContentBuilder.AppendLine(EmergencyAlertLog.AlertNo.);
        ContentBuilder.Append('Mission: ');
        ContentBuilder.Append(WardenMission.MissionNo.);
        ContentBuilder.Append(' — ');
        ContentBuilder.AppendLine(WardenMission.MissionName);
        ContentBuilder.Append('Incident: ');
        ContentBuilder.AppendLine(EmergencyAlertLog.IncidentType);
        ContentBuilder.Append('Territory: ');
        ContentBuilder.AppendLine(WardenMission.TerritoryCode);
        ContentBuilder.Append('Assigned Warden: ');
        ContentBuilder.AppendLine(WardenMission.AssignedWardenName);
        ContentBuilder.Append('Recipients: ');
        ContentBuilder.AppendLine(EmergencyAlertLog.Recipients);
        ContentBuilder.Append('SLA: Acknowledge within ');
        ContentBuilder.Append(Format(EmergencyAlertLog.SLAHours));
        ContentBuilder.AppendLine(' hour(s).');
        Message(ContentBuilder.ToText());
    end;
}
