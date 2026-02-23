namespace Nubimancy.MultiHabitat.Intelligence;

/// <summary>
/// Extends WeltinaIntelligenceSubscriptionTier (enum 58014) with the Emergency tier
/// introduced in GAP-053. Emergency subscribers receive immediate alert log entries and
/// priority intelligence reports as soon as unusual creature activity is detected by
/// IntelligenceReportGenerator — they do not wait for the next scheduled generation cycle.
///
/// The EmergencyAlertSubscriber codeunit (GAP-053) subscribes to
/// IntelligenceReportGenerator.OnUnusualCreatureActivityDetected and, for Emergency-tier
/// subscriptions only, immediately inserts a high-priority WeltinaIntelligenceReport and
/// an EmergencyAlertLog entry.
/// </summary>
enumextension 58015 WeltinaIntelligenceSubscriptionTierExt extends WeltinaIntelligenceSubscriptionTier
{
    value(3; Emergency)
    {
        Caption = 'Emergency';
    }
}
