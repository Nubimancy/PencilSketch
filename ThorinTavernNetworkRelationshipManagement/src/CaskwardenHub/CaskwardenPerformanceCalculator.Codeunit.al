namespace Nubimancy.TavernNetwork.CaskwardenHub;

using Nubimancy.TavernNetwork.TavernProfile;
using Thorin.TavernNetwork;

codeunit 63002 CaskwardenPerf.Calculator
{
    /// Calculates performance scores for all Caskwardens for the given period.
    procedure CalculateAllCaskwardens(PeriodStartDate: Date; PeriodEndDate: Date)
    var
        Resource: Record Resource;
    begin
        Resource.SetRange("Is Caskwarden", true);
        Resource.SetLoadFields("No.", "Hub Location Code");
        if Resource.FindSet() then
            repeat
                CalculateCaskwardenPerformance(Resource, PeriodStartDate, PeriodEndDate);
            until Resource.Next() = 0;
    end;

    /// Calculates performance for a single Caskwarden and creates a performance record.
    procedure CalculateCaskwardenPerformance(Resource: Record Resource; PeriodStartDate: Date; PeriodEndDate: Date)
    var
        PerfRecord: Record "Caskwarden Performance Record";
        IntEvents: Codeunit IntegrationEvents;
        OverallScore: Decimal;
        PerformanceScore: Decimal;
        IsHandled: Boolean;
    begin
        PerformanceScore := 0;
        IntEvents.OnBeforeCalculateCaskwardenPerformance(Resource."No.", PerformanceScore, IsHandled);
        if IsHandled then begin
            Resource."Overall Performance Score" := PerformanceScore;
            Resource."Last Review Date" := Today();
            Resource.Modify(true);
            exit;
        end;

        PerfRecord.Init();
        PerfRecord."Resource No." := Resource."No.";
        PerfRecord."Period Start Date" := PeriodStartDate;
        PerfRecord."Period End Date" := PeriodEndDate;
        PerfRecord."Location Code" := Resource."Hub Location Code";

        // Calculate component scores
        PerfRecord."Delivery Quality Pct." := CalculateDeliveryQuality(Resource."No.", PeriodStartDate, PeriodEndDate);
        PerfRecord."Inventory Accuracy Pct." := CalculateInventoryAccuracy(Resource."Hub Location Code");
        PerfRecord."Satisfaction Score" := CalculateSatisfactionScore(Resource."No.", PeriodStartDate, PeriodEndDate);
        PerfRecord."On-Time Delivery Pct." := CalculateOnTimeDelivery(Resource."No.", PeriodStartDate, PeriodEndDate);
        PerfRecord."Revenue vs. Budget Pct." := CalculateRevenueBudget(Resource."Hub Location Code", PeriodStartDate, PeriodEndDate);
        PerfRecord."Tavern Growth Count" := CalculateTavernGrowth(Resource."No.", PeriodStartDate, PeriodEndDate);
        PerfRecord."Quality Incidents" := CountQualityIncidents(Resource."Hub Location Code", PeriodStartDate, PeriodEndDate);
        PerfRecord."Major Incidents" := CountMajorIncidents(Resource."Hub Location Code", PeriodStartDate, PeriodEndDate);

        // Calculate overall score (weighted average)
        OverallScore := CalculateOverallScore(PerfRecord);
        PerfRecord."Overall Score" := OverallScore;
        PerfRecord.Rating := DetermineRating(OverallScore);
        PerfRecord.Insert(true);

        // Update resource with latest scores
        Resource."Overall Performance Score" := OverallScore;
        Resource."Current Rating" := PerfRecord.Rating;
        Resource."Last Review Date" := Today();
        Resource.Modify(true);

        PerformanceScore := OverallScore;
        IntEvents.OnAfterCalculateCaskwardenPerformance(Resource."No.", PerformanceScore);
    end;

    local procedure CalculateOverallScore(PerfRecord: Record "Caskwarden Performance Record"): Decimal
    var
        Score: Decimal;
    begin
        // Weighted: Delivery 25%, Inventory 20%, Satisfaction 20%, On-Time 20%, Financial 15%
        Score := (PerfRecord."Delivery Quality Pct." * 0.25) +
                 (PerfRecord."Inventory Accuracy Pct." * 0.20) +
                 (PerfRecord."Satisfaction Score" * 20.0 * 0.20) + // Convert 0-5 to 0-100
                 (PerfRecord."On-Time Delivery Pct." * 0.20) +
                 (NormalizeFinancialScore(PerfRecord."Revenue vs. Budget Pct.") * 0.15);

        // Deduct for quality incidents
        Score -= PerfRecord."Quality Incidents" * 1.0;
        Score -= PerfRecord."Major Incidents" * 5.0;

        if Score < 0 then
            Score := 0;
        if Score > 100 then
            Score := 100;

        exit(Score);
    end;

    local procedure NormalizeFinancialScore(RevenueVsBudgetPct: Decimal): Decimal
    begin
        // Convert revenue vs budget into 0-100 score
        if RevenueVsBudgetPct >= 15 then
            exit(100);
        if RevenueVsBudgetPct >= 0 then
            exit(70 + (RevenueVsBudgetPct / 15 * 30));
        exit(70 + (RevenueVsBudgetPct * 2)); // Negative budget = deduction
    end;

    /// Determines the Caskwarden rating based on overall score thresholds.
    procedure DetermineRating(OverallScore: Decimal): Enum "Caskwarden Rating"
    begin
        if OverallScore >= 90 then
            exit("Caskwarden Rating"::Exceptional);
        if OverallScore >= 80 then
            exit("Caskwarden Rating"::Strong);
        if OverallScore >= 70 then
            exit("Caskwarden Rating"::Satisfactory);
        exit("Caskwarden Rating"::NeedsImprovement);
    end;

    // Placeholder calculations - in production would aggregate from actual delivery/inventory data
    local procedure CalculateDeliveryQuality(ResourceNo: Code[20]; StartDate: Date; EndDate: Date): Decimal
    begin
        exit(85.0);
    end;

    local procedure CalculateInventoryAccuracy(LocationCode: Code[10]): Decimal
    begin
        exit(95.0);
    end;

    local procedure CalculateSatisfactionScore(ResourceNo: Code[20]; StartDate: Date; EndDate: Date): Decimal
    begin
        exit(4.0);
    end;

    local procedure CalculateOnTimeDelivery(ResourceNo: Code[20]; StartDate: Date; EndDate: Date): Decimal
    begin
        exit(90.0);
    end;

    local procedure CalculateRevenueBudget(LocationCode: Code[10]; StartDate: Date; EndDate: Date): Decimal
    begin
        exit(10.0);
    end;

    local procedure CalculateTavernGrowth(ResourceNo: Code[20]; StartDate: Date; EndDate: Date): Integer
    begin
        exit(0);
    end;

    local procedure CountQualityIncidents(LocationCode: Code[10]; StartDate: Date; EndDate: Date): Integer
    begin
        exit(0);
    end;

    local procedure CountMajorIncidents(LocationCode: Code[10]; StartDate: Date; EndDate: Date): Integer
    begin
        exit(0);
    end;
}
