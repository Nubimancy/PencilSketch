namespace Nubimancy.MultiHabitat.Intelligence;

using Nubimancy.MultiHabitat.Emergency;

/// <summary>
/// Subscribes to IntelligenceReportGenerator.OnUnusualCreatureActivityDetected and
/// provides immediate emergency response for Emergency-tier intelligence subscriptions.
///
/// When unusual creature activity is detected and the triggering subscription has
/// SubscriptionTier = Emergency, this codeunit:
///   1. Inserts a high-priority WeltinaIntelligenceReport marked with the current
///      timestamp (period = today only) to ensure Emergency subscribers receive
///      an immediate data snapshot rather than waiting for the next scheduled cycle.
///   2. Inserts an EmergencyAlertLog entry (table 58022) recording the subscriber,
///      subscription, and activity summary so the alert is fully auditable alongside
///      warden-mission-driven alerts from EmergencyAlertNotifier.
///
/// Basic and Standard tier subscriptions: no immediate action — those subscribers
/// receive unusual-activity data in their next scheduled periodic report.
/// Premium tier subscriptions: the OnUnusualCreatureActivityDetected event is raised
/// by IntelligenceReportGenerator but no immediate separate alert is created here;
/// Premium subscribers receive the same scheduled report with the activity flagged.
/// Emergency tier only: the full immediate-alert flow runs.
/// </summary>
codeunit 58009 EmergencyAlertSubscriber
{
    /// <summary>
    /// Event subscriber for IntelligenceReportGenerator.OnUnusualCreatureActivityDetected.
    /// Runs for every report that detected unusual activity; exits immediately unless
    /// the subscription tier is Emergency.
    /// </summary>
    [EventSubscriber(ObjectType::Codeunit, Codeunit::IntelligenceReportGenerator, OnUnusualCreatureActivityDetected, '', false, false)]
    local procedure HandleUnusualActivityDetected(var IntelligenceReport: Record WeltinaIntelligenceReport; var Subscription: Record IntelligenceSubscription)
    begin
        // Only Emergency-tier subscriptions receive immediate alerts
        if Subscription.SubscriptionTier <> Subscription.SubscriptionTier::Emergency then
            exit;

        CreateImmediateEmergencyReport(Subscription, IntelligenceReport);
        LogEmergencyAlert(Subscription, IntelligenceReport);
    end;

    /// <summary>
    /// Creates a high-priority WeltinaIntelligenceReport for the Emergency-tier subscription
    /// covering only the current day. This report is inserted immediately so that Emergency
    /// subscribers have an actionable intelligence record without delay.
    ///
    /// The report is pre-flagged with UnusualActivityDetected = true and marked with
    /// the activity summary from the triggering report.
    /// </summary>
    local procedure CreateImmediateEmergencyReport(var Subscription: Record IntelligenceSubscription; var TriggeringReport: Record WeltinaIntelligenceReport)
    var
        EmergencyReport: Record WeltinaIntelligenceReport;
        ContentBuilder: TextBuilder;
    begin
        // Build a brief content text for the immediate emergency report
        ContentBuilder.AppendLine('=== EMERGENCY CREATURE INTELLIGENCE ALERT ===');
        ContentBuilder.Append('Subscription: ');
        ContentBuilder.AppendLine(Subscription.SubscriptionNo.);
        ContentBuilder.Append('Tier: ');
        ContentBuilder.AppendLine(Format(Subscription.SubscriptionTier));
        ContentBuilder.Append('Alert Date: ');
        ContentBuilder.AppendLine(Format(Today()));
        ContentBuilder.AppendLine('');
        ContentBuilder.AppendLine('--- Unusual Activity Detected ---');
        ContentBuilder.AppendLine(TriggeringReport.UnusualActivitySummary);
        ContentBuilder.AppendLine('');
        ContentBuilder.AppendLine('--- Territory Risk Context ---');
        ContentBuilder.AppendLine(TriggeringReport.TerritoryRiskSummary);
        ContentBuilder.AppendLine('');
        ContentBuilder.Append('Triggered by report: ');
        ContentBuilder.AppendLine(TriggeringReport.ReportNo.);

        EmergencyReport.Init();
        EmergencyReport.ReportNo. := GenerateEmergencyReportNo();
        EmergencyReport.SubscriptionNo. := Subscription.SubscriptionNo.;
        EmergencyReport.SubscriptionTier := Subscription.SubscriptionTier;
        EmergencyReport.ReportPeriodStart := Today();
        EmergencyReport.ReportPeriodEnd := Today();
        EmergencyReport.GeneratedDate := CurrentDateTime();
        EmergencyReport.Delivered := false;
        EmergencyReport.UnusualActivityDetected := true;
        EmergencyReport.UnusualActivitySummary := TriggeringReport.UnusualActivitySummary;
        EmergencyReport.TerritoryRiskSummary := TriggeringReport.TerritoryRiskSummary;
        EmergencyReport.ReportContentText := CopyStr(ContentBuilder.ToText(), 1, MaxStrLen(EmergencyReport.ReportContentText));
        EmergencyReport.Insert(true);
    end;

    /// <summary>
    /// Inserts an EmergencyAlertLog (table 58022) entry recording that an Emergency-tier
    /// subscription was alerted due to unusual creature activity. This provides a unified
    /// audit trail in EmergencyAlertLog for both warden-mission-driven alerts
    /// (from EmergencyAlertNotifier) and intelligence-subscription-driven alerts.
    ///
    /// MissionNo. is left blank because this alert originates from intelligence activity,
    /// not from a warden mission dispatch. ProtocolNo. is left blank for the same reason.
    /// IncidentType captures the unusual activity summary as the incident description.
    /// </summary>
    local procedure LogEmergencyAlert(var Subscription: Record IntelligenceSubscription; var TriggeringReport: Record WeltinaIntelligenceReport)
    var
        AlertLog: Record EmergencyAlertLog;
    begin
        AlertLog.Init();
        AlertLog.AlertNo. := GenerateAlertNo();
        // MissionNo. intentionally left blank — intelligence-originated alert, not warden mission
        // ProtocolNo. intentionally left blank — no response protocol governs intelligence alerts
        AlertLog.AlertSentDateTime := CurrentDateTime();
        AlertLog.Recipients := CopyStr(Subscription.ContactEmail, 1, MaxStrLen(AlertLog.Recipients));
        AlertLog.NotificationMethod := 'Intelligence Subscription Alert';
        AlertLog.Acknowledged := false;
        AlertLog.IncidentType := CopyStr(
            'Emergency Intelligence Alert: ' + TriggeringReport.UnusualActivitySummary,
            1, MaxStrLen(AlertLog.IncidentType));
        AlertLog.SLAHours := 1;  // Emergency tier SLA: acknowledge within 1 hour
        AlertLog.Insert(true);
    end;

    /// <summary>
    /// Generates a sequential emergency report number in the format EMRPT-XXXXX.
    /// Uses a different prefix from standard reports (RPT-XXXXXX) to distinguish
    /// immediate emergency reports from scheduled periodic reports.
    /// </summary>
    local procedure GenerateEmergencyReportNo(): Code[20]
    var
        LastReport: Record WeltinaIntelligenceReport;
    begin
        LastReport.SetCurrentKey(ReportNo.);
        LastReport.SetFilter(ReportNo., 'EMRPT*');
        if LastReport.FindLast() then
            exit(IncStr(LastReport.ReportNo.));
        exit('EMRPT-00001');
    end;

    /// <summary>
    /// Generates a sequential alert log number for intelligence-originated alerts.
    /// Uses the INTALT prefix to distinguish intelligence alerts from warden-mission
    /// alerts which use the EMRG prefix (from EmergencyAlertNotifier).
    /// </summary>
    local procedure GenerateAlertNo(): Code[20]
    var
        AlertLog: Record EmergencyAlertLog;
    begin
        AlertLog.SetCurrentKey(AlertNo.);
        AlertLog.SetFilter(AlertNo., 'INTALT*');
        if AlertLog.FindLast() then
            exit(IncStr(AlertLog.AlertNo.));
        exit('INTALT-00001');
    end;
}
