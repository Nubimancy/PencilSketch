namespace Nubimancy.CaravanFestival.Intelligence;

using Nubimancy.CaravanFestival.MarketAnalysis;
using Nubimancy.CaravanFestival.Opportunity;
using Nubimancy.CaravanFestival.Profitability;

codeunit 52041 ReportGenerationEngine
{
    /// <summary>
    /// Assembles an IntelligenceReport for a subscription by reading route difficulty,
    /// market analysis, competitor, and cultural data for the subscribed territories.
    /// The assembled report is stored as a BLOB on the IntelligenceReport record.
    /// </summary>

    var
        SubscriptionNotFoundErr: Label 'Intelligence subscription %1 was not found.', Comment = '%1 = Subscription No.';
        SubscriptionInactiveErr: Label 'Intelligence subscription %1 is not active. Activate the subscription before generating a report.', Comment = '%1 = Subscription No.';
        ReportGeneratedMsg: Label 'Intelligence report %1 generated successfully for subscription %2. Period: %3 to %4.', Comment = '%1 = Report No., %2 = Subscription No., %3 = Period Start, %4 = Period End';
        NoSubscriptionsDueMsg: Label 'No active subscriptions are due for report generation at this time.';

    /// <summary>
    /// Generates an intelligence report for the specified subscription covering
    /// the period from PeriodStart to PeriodEnd.
    /// </summary>
    procedure GenerateReport(SubscriptionNo: Code[20]; PeriodStart: Date; PeriodEnd: Date): Code[20]
    var
        Subscription: Record "Intelligence Subscription";
        Report: Record "Intelligence Report";
        ReportNo: Code[20];
    begin
        if not Subscription.Get(SubscriptionNo) then
            Error(SubscriptionNotFoundErr, SubscriptionNo);
        if not Subscription.Active then
            Error(SubscriptionInactiveErr, SubscriptionNo);

        ReportNo := GenerateReportNo();

        Report.Init();
        Report.ReportNo := ReportNo;
        Report.SubscriptionNo := SubscriptionNo;
        Report.ReportPeriodStart := PeriodStart;
        Report.ReportPeriodEnd := PeriodEnd;
        Report.GeneratedDate := Today();
        Report.Delivered := false;

        // Collect coverage metadata from subscribed territories
        PopulateCoverageData(Report, Subscription);

        // Assemble report content from market, competitor, cultural, and route data
        AssembleReportContent(Report, Subscription, PeriodStart, PeriodEnd);

        Report.Insert(true);

        // Update last report date on subscription
        Subscription.LastReportDate := Today();
        Subscription.Modify(true);

        Message(ReportGeneratedMsg, ReportNo, SubscriptionNo, PeriodStart, PeriodEnd);
        exit(ReportNo);
    end;

    /// <summary>
    /// Generates reports for all active subscriptions that are due based on
    /// their ReportFrequencyDays and LastReportDate.
    /// </summary>
    procedure GenerateDueReports()
    var
        Subscription: Record "Intelligence Subscription";
        DueCount: Integer;
        NextReportDate: Date;
    begin
        Subscription.SetRange(Active, true);
        if not Subscription.FindSet() then begin
            Message(NoSubscriptionsDueMsg);
            exit;
        end;

        repeat
            NextReportDate := CalcDate('<+' + Format(Subscription.ReportFrequencyDays) + 'D>',
                Subscription.LastReportDate);
            if (Subscription.LastReportDate = 0D) or (NextReportDate <= Today()) then begin
                GenerateReport(
                    Subscription.SubscriptionNo,
                    CalcDate('<-' + Format(Subscription.ReportFrequencyDays) + 'D>', Today()),
                    Today());
                DueCount += 1;
            end;
        until Subscription.Next() = 0;

        if DueCount = 0 then
            Message(NoSubscriptionsDueMsg);
    end;

    /// <summary>
    /// Marks an intelligence report as delivered.
    /// </summary>
    procedure MarkDelivered(ReportNo: Code[20])
    var
        Report: Record "Intelligence Report";
    begin
        Report.Get(ReportNo);
        Report.Delivered := true;
        Report.DeliveredDate := Today();
        Report.Modify(true);
    end;

    local procedure PopulateCoverageData(var Report: Record "Intelligence Report"; Subscription: Record "Intelligence Subscription")
    var
        TradeOpp: Record "Trade Opportunity";
        CompIntel: Record "Competitive Intelligence";
        RouteProfitability: Record "Route Profitability";
    begin
        Report.CitiesCovered := Subscription.TerritoryCoverage;

        // Count opportunities in the subscribed territory
        Report.OpportunityCount := TradeOpp.Count();

        // Count active competitors tracked
        CompIntel.SetRange(Active, true);
        Report.CompetitorCount := CompIntel.Count();

        // Summarise routes covered (top routes by profitability)
        RouteProfitability.SetCurrentKey(ProfitabilityPct);
        RouteProfitability.Ascending(false);
        if RouteProfitability.FindFirst() then
            Report.RoutesCovered := RouteProfitability.RouteCode;
    end;

    local procedure AssembleReportContent(var Report: Record "Intelligence Report"; Subscription: Record "Intelligence Subscription"; PeriodStart: Date; PeriodEnd: Date)
    var
        ReportWriter: TextBuilder;
        ContentStream: OutStream;
    begin
        ReportWriter.AppendLine('=== INTELLIGENCE REPORT ===');
        ReportWriter.AppendLine('Subscription: ' + Subscription.SubscriptionNo);
        ReportWriter.AppendLine('Tier: ' + Format(Subscription.SubscriptionTier));
        ReportWriter.AppendLine('Territory: ' + Subscription.TerritoryCoverage);
        ReportWriter.AppendLine('Period: ' + Format(PeriodStart) + ' to ' + Format(PeriodEnd));
        ReportWriter.AppendLine('Generated: ' + Format(Today()));
        ReportWriter.AppendLine('');
        ReportWriter.AppendLine('--- MARKET INTELLIGENCE ---');
        AppendMarketSummary(ReportWriter, Subscription.TerritoryCoverage, PeriodStart, PeriodEnd);
        ReportWriter.AppendLine('');
        ReportWriter.AppendLine('--- ROUTE PROFITABILITY ---');
        AppendRouteSummary(ReportWriter, PeriodStart, PeriodEnd);
        ReportWriter.AppendLine('');
        ReportWriter.AppendLine('--- COMPETITIVE LANDSCAPE ---');
        AppendCompetitorSummary(ReportWriter);
        ReportWriter.AppendLine('');
        ReportWriter.AppendLine('--- TRADE OPPORTUNITIES ---');
        AppendOpportunitySummary(ReportWriter);

        Report.ReportContent.CreateOutStream(ContentStream, TextEncoding::UTF8);
        ContentStream.WriteText(ReportWriter.ToText());
    end;

    local procedure AppendMarketSummary(var Writer: TextBuilder; TerritoryCoverage: Text[250]; PeriodStart: Date; PeriodEnd: Date)
    var
        CityMarket: Record "City Market Analysis";
    begin
        CityMarket.SetCurrentKey(CityCode, ItemCategoryCode);
        CityMarket.SetFilter(AnalysisDate, '%1..%2', PeriodStart, PeriodEnd);
        if CityMarket.FindSet() then
            repeat
                if TerritoryCoverage = '' then
                    Writer.AppendLine(CityMarket.CityCode + ' / ' + CityMarket.ItemCategoryCode +
                        ': Demand=' + Format(CityMarket.DemandLevel) +
                        ', AvgPrice=' + Format(CityMarket.AveragePrice))
                else
                    if TerritoryCoverage.Contains(CityMarket.CityCode) then
                        Writer.AppendLine(CityMarket.CityCode + ' / ' + CityMarket.ItemCategoryCode +
                            ': Demand=' + Format(CityMarket.DemandLevel) +
                            ', AvgPrice=' + Format(CityMarket.AveragePrice));
            until CityMarket.Next() = 0
        else
            Writer.AppendLine('No market analysis data available for this period.');
    end;

    local procedure AppendRouteSummary(var Writer: TextBuilder; PeriodStart: Date; PeriodEnd: Date)
    var
        RouteProfitability: Record "Route Profitability";
    begin
        RouteProfitability.SetFilter(PeriodStartDate, '%1..%2', PeriodStart, PeriodEnd);
        RouteProfitability.SetCurrentKey(ProfitabilityPct);
        RouteProfitability.Ascending(false);
        if RouteProfitability.FindSet() then
            repeat
                Writer.AppendLine('Route: ' + RouteProfitability.RouteCode +
                    ' | Profitability: ' + Format(RouteProfitability.ProfitabilityPct) + '%' +
                    ' | Trend: ' + Format(RouteProfitability.TrendDirection));
            until RouteProfitability.Next() = 0
        else
            Writer.AppendLine('No route profitability data available for this period.');
    end;

    local procedure AppendCompetitorSummary(var Writer: TextBuilder)
    var
        CompIntel: Record "Competitive Intelligence";
    begin
        CompIntel.SetRange(Active, true);
        if CompIntel.FindSet() then
            repeat
                Writer.AppendLine('City: ' + CompIntel.CityCode +
                    ' | Category: ' + CompIntel.ItemCategoryCode +
                    ' | Competitor: ' + CompIntel.CompetitorName +
                    ' | Price Level: ' + Format(CompIntel.CompetitorPriceLevel));
            until CompIntel.Next() = 0
        else
            Writer.AppendLine('No active competitor data on record.');
    end;

    local procedure AppendOpportunitySummary(var Writer: TextBuilder)
    var
        TradeOpp: Record "Trade Opportunity";
    begin
        TradeOpp.SetFilter(Status, '%1|%2',
            "Opportunity Status"::Identified,
            "Opportunity Status"::Evaluating);
        if TradeOpp.FindSet() then
            repeat
                Writer.AppendLine('Opportunity: ' + TradeOpp.Description +
                    ' | Type: ' + Format(TradeOpp.OpportunityType) +
                    ' | Diff%: ' + Format(TradeOpp.PriceDifferentialPct));
            until TradeOpp.Next() = 0
        else
            Writer.AppendLine('No open trade opportunities at this time.');
    end;

    local procedure GenerateReportNo(): Code[20]
    var
        ExistingReport: Record "Intelligence Report";
        NextNo: Integer;
        Prefix: Text[3];
    begin
        Prefix := 'IR-';
        ExistingReport.SetCurrentKey(ReportNo);
        ExistingReport.Ascending(false);
        if ExistingReport.FindFirst() then
            if StrLen(ExistingReport.ReportNo) > 3 then
                Evaluate(NextNo, CopyStr(ExistingReport.ReportNo, 4));
        NextNo += 1;
        exit(CopyStr(Prefix + Format(NextNo), 1, 20));
    end;
}
