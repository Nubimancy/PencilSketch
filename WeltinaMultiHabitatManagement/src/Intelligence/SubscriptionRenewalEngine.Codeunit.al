namespace Nubimancy.MultiHabitat.Intelligence;

/// <summary>
/// Manages the renewal lifecycle for creature intelligence subscriptions.
///
/// Two main workflows:
///   1. Expiry scanning — ScanApproachingRenewals(DaysAhead) finds active subscriptions
///      whose RenewalDate falls within the next DaysAhead days and returns them for
///      display on SubscriptionRenewalList (page 58030).  The default threshold used by
///      the job-queue entry point is 30 days.
///
///   2. Renewal processing — ProcessRenewal(Subscription, RenewalPeriodMonths) extends
///      the subscription's RenewalDate by the specified number of months, logs a
///      SubscriptionRenewalLog entry, and raises OnSubscriptionRenewed so downstream
///      subscribers can send renewal confirmation notices or update external systems.
///
/// Job-queue entry point: RunScheduledRenewalScan
///   Designed to be called from a Job Queue entry (ObjectType = Codeunit, Object ID = 58008).
///   Scans for subscriptions due within 30 days and raises OnRenewalNoticeRequired for
///   each one found, enabling notification workflows without auto-processing renewals.
/// </summary>
codeunit 58008 SubscriptionRenewalEngine
{
    /// <summary>
    /// Job-queue-ready entry point. Scans active subscriptions approaching renewal within
    /// the default 30-day window. For each subscription found, raises OnRenewalNoticeRequired
    /// so external notification subscribers can dispatch renewal notices to clients.
    /// Call this from a Job Queue entry scheduled to run daily or weekly.
    /// </summary>
    procedure RunScheduledRenewalScan()
    var
        Subscription: Record IntelligenceSubscription;
        ExpiryThreshold: Date;
    begin
        ExpiryThreshold := CalcDate('<+30D>', Today());

        Subscription.SetRange(Active, true);
        Subscription.SetFilter(RenewalDate, '<=%1', ExpiryThreshold);
        Subscription.SetFilter(RenewalDate, '>=%1', Today());

        if Subscription.FindSet() then
            repeat
                OnRenewalNoticeRequired(Subscription);
            until Subscription.Next() = 0;
    end;

    /// <summary>
    /// Returns the set of active subscriptions whose RenewalDate falls within the
    /// next DaysAhead calendar days (inclusive of today).
    /// The caller is responsible for iterating the returned record variable.
    /// </summary>
    procedure GetSubscriptionsApproachingRenewal(DaysAhead: Integer; var Subscription: Record IntelligenceSubscription)
    var
        ExpiryThreshold: Date;
    begin
        ExpiryThreshold := CalcDate('<+' + Format(DaysAhead) + 'D>', Today());

        Subscription.Reset();
        Subscription.SetRange(Active, true);
        Subscription.SetFilter(RenewalDate, '<=%1', ExpiryThreshold);
        Subscription.SetFilter(RenewalDate, '>=%1', Today());
    end;

    /// <summary>
    /// Returns the count of active subscriptions whose RenewalDate has already passed
    /// (overdue for renewal). Used by SubscriptionRenewalList to show an overdue count.
    /// </summary>
    procedure GetOverdueRenewalCount(): Integer
    var
        Subscription: Record IntelligenceSubscription;
    begin
        Subscription.SetRange(Active, true);
        Subscription.SetFilter(RenewalDate, '<%1', Today());
        exit(Subscription.Count());
    end;

    /// <summary>
    /// Processes a renewal for the given subscription by extending RenewalDate by
    /// RenewalPeriodMonths calendar months. Inserts a SubscriptionRenewalLog entry
    /// and raises OnSubscriptionRenewed for downstream notification.
    ///
    /// Parameters:
    ///   Subscription         - The active IntelligenceSubscription to renew.
    ///   RenewalPeriodMonths  - Number of months to extend. Standard is 12 for annual,
    ///                          6 for semi-annual, 1 for monthly subscriptions.
    ///   AutomaticRenewal     - Pass true when called from the job-queue scan, false
    ///                          when triggered manually by a user on the renewal list.
    /// </summary>
    procedure ProcessRenewal(var Subscription: Record IntelligenceSubscription; RenewalPeriodMonths: Integer; AutomaticRenewal: Boolean)
    var
        RenewalLog: Record SubscriptionRenewalLog;
        PreviousRenewalDate: Date;
        NewRenewalDate: Date;
    begin
        if not Subscription.Active then
            Error('Cannot renew inactive subscription %1.', Subscription.SubscriptionNo.);

        if RenewalPeriodMonths <= 0 then
            Error('Renewal period must be at least 1 month. Subscription: %1.', Subscription.SubscriptionNo.);

        PreviousRenewalDate := Subscription.RenewalDate;

        // Extend from current RenewalDate if it is in the future, else extend from today
        if PreviousRenewalDate >= Today() then
            NewRenewalDate := CalcDate('<+' + Format(RenewalPeriodMonths) + 'M>', PreviousRenewalDate)
        else
            NewRenewalDate := CalcDate('<+' + Format(RenewalPeriodMonths) + 'M>', Today());

        Subscription.RenewalDate := NewRenewalDate;
        Subscription.Modify(true);

        InsertRenewalLog(Subscription, PreviousRenewalDate, NewRenewalDate, AutomaticRenewal, RenewalLog);

        OnSubscriptionRenewed(Subscription, RenewalLog);
    end;

    /// <summary>
    /// Inserts a SubscriptionRenewalLog entry recording the renewal event.
    /// </summary>
    local procedure InsertRenewalLog(var Subscription: Record IntelligenceSubscription; PreviousDate: Date; NewDate: Date; AutomaticRenewal: Boolean; var RenewalLog: Record SubscriptionRenewalLog)
    begin
        RenewalLog.Init();
        RenewalLog.RenewalLogNo. := GenerateRenewalLogNo();
        RenewalLog.SubscriptionNo. := Subscription.SubscriptionNo.;
        RenewalLog.SubscriptionTierAtRenewal := Subscription.SubscriptionTier;
        RenewalLog.PreviousRenewalDate := PreviousDate;
        RenewalLog.NewRenewalDate := NewDate;
        RenewalLog.RenewalProcessedDateTime := CurrentDateTime();
        RenewalLog.ProcessedBy := CopyStr(UserId(), 1, MaxStrLen(RenewalLog.ProcessedBy));
        RenewalLog.AutomaticRenewal := AutomaticRenewal;
        RenewalLog.Insert(true);
    end;

    /// <summary>
    /// Generates a sequential renewal log number in the format RENEW-XXXXXX.
    /// </summary>
    local procedure GenerateRenewalLogNo(): Code[20]
    var
        LastLog: Record SubscriptionRenewalLog;
    begin
        LastLog.SetCurrentKey(RenewalLogNo.);
        if LastLog.FindLast() then
            exit(IncStr(LastLog.RenewalLogNo.));
        exit('RENEW-000001');
    end;

    /// <summary>
    /// Integration event raised for each subscription approaching renewal during the
    /// scheduled scan. Subscribe to send renewal notice communications to the client.
    ///
    /// Parameters:
    ///   Subscription - The subscription approaching its renewal date.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnRenewalNoticeRequired(var Subscription: Record IntelligenceSubscription)
    begin
    end;

    /// <summary>
    /// Integration event raised after a subscription renewal has been processed and
    /// the SubscriptionRenewalLog entry inserted. Subscribe to send renewal confirmation
    /// communications or to update external subscriber management systems.
    ///
    /// Parameters:
    ///   Subscription  - The subscription that was renewed (with updated RenewalDate).
    ///   RenewalLog    - The log entry recording the renewal details.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnSubscriptionRenewed(var Subscription: Record IntelligenceSubscription; var RenewalLog: Record SubscriptionRenewalLog)
    begin
    end;
}
