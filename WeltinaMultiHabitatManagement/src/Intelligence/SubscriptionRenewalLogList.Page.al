namespace Nubimancy.MultiHabitat.Intelligence;

/// <summary>
/// Read-only list of SubscriptionRenewalLog entries providing an audit trail of
/// all processed subscription renewals. Shows both manual renewals (processed by
/// a user via SubscriptionRenewalList) and automatic renewals (processed by the
/// SubscriptionRenewalEngine job-queue entry point).
///
/// Accessible from:
///   - SubscriptionRenewalList via the Renewal Log action (filtered to selected subscription)
///   - IntelligenceSubscriptionCard via navigation
/// </summary>
page 58031 SubscriptionRenewalLogList
{
    Caption = 'Subscription Renewal Log';
    PageType = List;
    SourceTable = SubscriptionRenewalLog;
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(RenewalEntries)
            {
                field(RenewalLogNo.; Rec.RenewalLogNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique renewal log number.';
                }
                field(SubscriptionNo.; Rec.SubscriptionNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the subscription that was renewed.';
                }
                field(ClientNo.; Rec.ClientNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the client holding the renewed subscription.';
                }
                field(SubscriptionTierAtRenewal; Rec.SubscriptionTierAtRenewal)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the subscription tier at the time of renewal.';
                }
                field(PreviousRenewalDate; Rec.PreviousRenewalDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the renewal date before this renewal was processed.';
                }
                field(NewRenewalDate; Rec.NewRenewalDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the new renewal date set by this renewal.';
                }
                field(RenewalProcessedDateTime; Rec.RenewalProcessedDateTime)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies when this renewal was processed.';
                }
                field(ProcessedBy; Rec.ProcessedBy)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies who processed this renewal.';
                }
                field(AutomaticRenewal; Rec.AutomaticRenewal)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies whether this renewal was processed automatically by the scheduled job queue entry.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies any notes recorded at the time of renewal.';
                }
            }
        }
    }
}
