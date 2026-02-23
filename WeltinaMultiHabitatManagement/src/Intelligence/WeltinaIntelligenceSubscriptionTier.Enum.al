namespace Nubimancy.MultiHabitat.Intelligence;

/// <summary>
/// Defines the tier levels for creature intelligence data subscriptions.
/// Basic: periodic summary reports on territory risk levels.
/// Standard: richer reports including species population trends and behavioral patterns.
/// Premium: full data access including CreatureBehavioralLog observations and unusual-activity alerts
/// routed via EmergencyAlertNotifier infrastructure.
/// Emergency tier with real-time alerting is implemented in GAP-053 (SubscriptionRenewalWorkflow).
/// </summary>
enum 58014 WeltinaIntelligenceSubscriptionTier
{
    Extensible = true;

    value(0; Basic)
    {
        Caption = 'Basic';
    }
    value(1; Standard)
    {
        Caption = 'Standard';
    }
    value(2; Premium)
    {
        Caption = 'Premium';
    }
}
