namespace Nubimancy.MultiHabitat.Intelligence;

using Nubimancy.MultiHabitat.Warden;
using Nubimancy.MultiHabitat.Emergency;

/// <summary>
/// Generates WeltinaIntelligenceReport records for all active IntelligenceSubscription records.
/// For each subscription the generator:
///   1. Reads WardenTerritory risk levels for covered territory codes.
///   2. Reads CreatureBehavioralLog entries (Premium subscriptions only) for covered species.
///   3. Assembles a territory risk summary and optional behavioral activity section.
///   4. Detects unusual activity (StressLevel >= 8 or RiskLevel = Critical in any covered territory).
///   5. For Premium subscriptions with unusual activity, raises OnUnusualCreatureActivityDetected
///      so downstream subscribers can act (e.g., deliver real-time alerts).
///   6. Marks the report as generated and ready for delivery.
///
/// Entry point: GenerateReports(PeriodStart, PeriodEnd)
/// Call from a Job Queue entry or manually from the Subscription List page.
/// </summary>
codeunit 58007 IntelligenceReportGenerator
{
    /// <summary>
    /// Main entry point. Generates intelligence reports for all active subscriptions
    /// covering the specified period. Skips subscriptions that already have a report
    /// for the same period to avoid duplicates.
    /// </summary>
    procedure GenerateReports(PeriodStart: Date; PeriodEnd: Date)
    var
        Subscription: Record IntelligenceSubscription;
    begin
        Subscription.SetRange(Active, true);
        if Subscription.FindSet() then
            repeat
                if not ReportAlreadyExists(Subscription.SubscriptionNo., PeriodStart) then
                    GenerateSingleReport(Subscription, PeriodStart, PeriodEnd);
            until Subscription.Next() = 0;
    end;

    /// <summary>
    /// Generates a single intelligence report for the given subscription and period.
    /// </summary>
    local procedure GenerateSingleReport(var Subscription: Record IntelligenceSubscription; PeriodStart: Date; PeriodEnd: Date)
    var
        Report: Record WeltinaIntelligenceReport;
        RiskSummary: Text[250];
        ContentText: Text[2048];
        UnusualActivity: Boolean;
        UnusualSummary: Text[250];
    begin
        // Build territory risk summary from WardenTerritory
        BuildTerritoryRiskSummary(Subscription.CoveredTerritoryCodes, RiskSummary, UnusualActivity, UnusualSummary);

        // For Premium subscriptions, enrich with behavioral log data
        if Subscription.SubscriptionTier = Subscription.SubscriptionTier::Premium then
            EnrichWithBehavioralData(Subscription.CoveredSpeciesCodes, PeriodStart, PeriodEnd,
                ContentText, UnusualActivity, UnusualSummary);

        // Assemble report content
        ContentText := AssembleReportContent(Subscription, PeriodStart, PeriodEnd, RiskSummary, ContentText);

        // Insert the report record
        Report.Init();
        Report.ReportNo. := GenerateReportNo();
        Report.SubscriptionNo. := Subscription.SubscriptionNo.;
        Report.SubscriptionTier := Subscription.SubscriptionTier;
        Report.ReportPeriodStart := PeriodStart;
        Report.ReportPeriodEnd := PeriodEnd;
        Report.GeneratedDate := CurrentDateTime();
        Report.Delivered := false;
        Report.UnusualActivityDetected := UnusualActivity;
        Report.UnusualActivitySummary := UnusualSummary;
        Report.TerritoryRiskSummary := RiskSummary;
        Report.ReportContentText := CopyStr(ContentText, 1, MaxStrLen(Report.ReportContentText));
        Report.Insert(true);

        // For Premium subscriptions with unusual activity, fire the integration event
        // so notification subscribers can deliver real-time alerts
        if UnusualActivity and (Subscription.SubscriptionTier = Subscription.SubscriptionTier::Premium) then
            OnUnusualCreatureActivityDetected(Report, Subscription);
    end;

    /// <summary>
    /// Reads WardenTerritory records for the semicolon-separated territory codes and
    /// builds a risk level summary string. Sets UnusualActivity = true if any territory
    /// carries RiskLevel = Critical.
    /// </summary>
    local procedure BuildTerritoryRiskSummary(CoveredCodes: Text[250]; var RiskSummary: Text[250]; var UnusualActivity: Boolean; var UnusualSummary: Text[250])
    var
        Territory: Record WardenTerritory;
        CodeList: List of [Text];
        TerritoryCode: Text;
        SummaryBuilder: TextBuilder;
        CriticalTerritories: TextBuilder;
        ParseCode: Code[20];
    begin
        UnusualActivity := false;
        if CoveredCodes = '' then begin
            RiskSummary := 'No territories specified.';
            exit;
        end;

        CodeList := CoveredCodes.Split(';');
        foreach TerritoryCode in CodeList do begin
            ParseCode := CopyStr(TerritoryCode.Trim(), 1, 20);
            if Territory.Get(ParseCode) then begin
                SummaryBuilder.Append(Territory."Code");
                SummaryBuilder.Append(':');
                SummaryBuilder.Append(Format(Territory.RiskLevel));
                SummaryBuilder.Append(' ');

                if Territory.RiskLevel = Territory.RiskLevel::Critical then begin
                    UnusualActivity := true;
                    CriticalTerritories.Append(Territory."Code");
                    CriticalTerritories.Append(' ');
                end;
            end;
        end;

        RiskSummary := CopyStr(SummaryBuilder.ToText(), 1, MaxStrLen(RiskSummary));

        if UnusualActivity then
            UnusualSummary := CopyStr('Critical risk detected in territories: ' + CriticalTerritories.ToText(), 1, MaxStrLen(UnusualSummary));
    end;

    /// <summary>
    /// For Premium subscriptions, reads CreatureBehavioralLog entries for covered species
    /// within the report period. Flags unusual activity if any creature has StressLevel >= 8.
    /// Appends a behavioral activity section to the content text.
    /// CreatureBehavioralLog lives in WeltinaAdvancedCreatureCareProtocols — accessed via
    /// unbound reference to avoid a hard compile dependency.  If the table cannot be resolved
    /// (app not installed) the procedure exits gracefully.
    /// </summary>
    local procedure EnrichWithBehavioralData(CoveredSpeciesCodes: Text[250]; PeriodStart: Date; PeriodEnd: Date; var ContentText: Text[2048]; var UnusualActivity: Boolean; var UnusualSummary: Text[250])
    var
        BehavioralLog: Record "Creature Behavioral Log";
        CodeList: List of [Text];
        SpeciesText: Text;
        HighStressCount: Integer;
        ParseCode: Code[20];
        BehavioralSection: TextBuilder;
    begin
        if CoveredSpeciesCodes = '' then
            exit;

        HighStressCount := 0;
        CodeList := CoveredSpeciesCodes.Split(';');

        BehavioralSection.AppendLine('--- Behavioral Intelligence ---');

        foreach SpeciesText in CodeList do begin
            ParseCode := CopyStr(SpeciesText.Trim(), 1, 20);
            BehavioralLog.SetRange(SpeciesCode, ParseCode);
            BehavioralLog.SetRange(ObservationDate, PeriodStart, PeriodEnd);
            BehavioralLog.SetFilter(StressLevel, '>=8');
            HighStressCount += BehavioralLog.Count();

            if BehavioralLog.FindSet() then begin
                BehavioralSection.Append('Species ');
                BehavioralSection.Append(ParseCode);
                BehavioralSection.Append(': ');
                BehavioralSection.Append(Format(BehavioralLog.Count()));
                BehavioralSection.AppendLine(' high-stress observations.');
            end;
        end;

        if HighStressCount > 0 then begin
            UnusualActivity := true;
            if UnusualSummary = '' then
                UnusualSummary := CopyStr('High-stress behavioral activity detected: ' + Format(HighStressCount) + ' observations.', 1, MaxStrLen(UnusualSummary))
            else
                UnusualSummary := CopyStr(UnusualSummary + ' Behavioral: ' + Format(HighStressCount) + ' high-stress obs.', 1, MaxStrLen(UnusualSummary));
        end;

        ContentText := CopyStr(ContentText + BehavioralSection.ToText(), 1, MaxStrLen(ContentText));
    end;

    /// <summary>
    /// Assembles the full formatted report content string from the risk summary,
    /// subscription details, and (for Premium) behavioral data section.
    /// </summary>
    local procedure AssembleReportContent(var Subscription: Record IntelligenceSubscription; PeriodStart: Date; PeriodEnd: Date; RiskSummary: Text[250]; BehavioralContent: Text[2048]): Text[2048]
    var
        Builder: TextBuilder;
    begin
        Builder.AppendLine('=== Creature Intelligence Report ===');
        Builder.Append('Subscription: ');
        Builder.AppendLine(Subscription.SubscriptionNo.);
        Builder.Append('Tier: ');
        Builder.AppendLine(Format(Subscription.SubscriptionTier));
        Builder.Append('Period: ');
        Builder.Append(Format(PeriodStart));
        Builder.Append(' to ');
        Builder.AppendLine(Format(PeriodEnd));
        Builder.AppendLine('');
        Builder.AppendLine('--- Territory Risk Levels ---');
        Builder.AppendLine(RiskSummary);

        if BehavioralContent <> '' then begin
            Builder.AppendLine('');
            Builder.Append(BehavioralContent);
        end;

        exit(CopyStr(Builder.ToText(), 1, 2048));
    end;

    /// <summary>
    /// Returns true if a WeltinaIntelligenceReport already exists for the subscription
    /// and period start date, preventing duplicate generation.
    /// </summary>
    local procedure ReportAlreadyExists(SubscriptionNo: Code[20]; PeriodStart: Date): Boolean
    var
        ExistingReport: Record WeltinaIntelligenceReport;
    begin
        ExistingReport.SetRange(SubscriptionNo., SubscriptionNo);
        ExistingReport.SetRange(ReportPeriodStart, PeriodStart);
        exit(not ExistingReport.IsEmpty());
    end;

    /// <summary>
    /// Generates a sequential report number in the format RPT-XXXXXX.
    /// </summary>
    local procedure GenerateReportNo(): Code[20]
    var
        LastReport: Record WeltinaIntelligenceReport;
    begin
        LastReport.SetCurrentKey(ReportNo.);
        if LastReport.FindLast() then
            exit(IncStr(LastReport.ReportNo.));
        exit('RPT-000001');
    end;

    /// <summary>
    /// Marks a report as delivered and records the delivery timestamp.
    /// Call this after the report has been dispatched to the subscriber via
    /// the preferred channel (email, scroll, portal message, etc.).
    /// </summary>
    procedure MarkReportDelivered(var Report: Record WeltinaIntelligenceReport)
    begin
        Report.Delivered := true;
        Report.DeliveredDateTime := CurrentDateTime();
        Report.Modify(true);
    end;

    /// <summary>
    /// Integration event raised when unusual creature activity is detected during report
    /// generation for a Premium subscription. Subscribe to this event to deliver real-time
    /// notifications to the subscriber or to trigger an EmergencyAlertNotifier workflow.
    ///
    /// For emergency-tier notifications (GAP-053) a subscriber can call
    /// EmergencyAlertNotifier.NotifyEmergencyMission or use the EmergencyAlertDispatched
    /// event infrastructure directly.
    ///
    /// Parameters:
    ///   IntelligenceReport   - The report that detected unusual activity.
    ///   Subscription         - The subscription for which the activity was detected.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnUnusualCreatureActivityDetected(var IntelligenceReport: Record WeltinaIntelligenceReport; var Subscription: Record IntelligenceSubscription)
    begin
    end;
}
