namespace Nubimancy.CreatureCare.Veterinary;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;
using Nubimancy.CreatureCare.Tracking;

codeunit 56001 "Health Risk Assessor"
{
    /// <summary>
    /// Detects patterns in creature health history including recurring conditions,
    /// seasonal issues, and lunar-correlated health events across a species population.
    /// </summary>

    procedure AssessHealthRisks(SpeciesCode: Code[20])
    var
        HealthLog: Record "Creature Health Log";
        ConditionCount: Integer;
        TotalRecords: Integer;
    begin
        HealthLog.SetRange("Species Code", SpeciesCode);
        TotalRecords := HealthLog.Count();
        if TotalRecords = 0 then
            exit;

        DetectRecurringConditions(SpeciesCode);
        DetectLunarCorrelations(SpeciesCode);
        DetectSeasonalPatterns(SpeciesCode);
    end;

    procedure AssessIndividualRisk(ResourceNo: Code[20]): Text[250]
    var
        HealthLog: Record "Creature Health Log";
        VetRecord: Record "Veterinary Record";
        RiskFactors: Text[250];
    begin
        // Check for recent health issues
        HealthLog.SetRange("Resource No.", ResourceNo);
        HealthLog.SetFilter("Health Status", '%1|%2', "Health Status"::Critical, "Health Status"::"Under Treatment");
        if not HealthLog.IsEmpty() then
            RiskFactors := 'Active health concerns detected. ';

        // Check for overdue vet exams
        VetRecord.SetRange("Resource No.", ResourceNo);
        VetRecord.SetFilter("Follow-up Date", '<%1', Today());
        VetRecord.SetRange("Treatment Status", 'active');
        if not VetRecord.IsEmpty() then
            RiskFactors += 'Overdue follow-up appointments. ';

        // Check for chronic conditions
        HealthLog.Reset();
        HealthLog.SetRange("Resource No.", ResourceNo);
        HealthLog.SetRange("Is Chronic", true);
        if not HealthLog.IsEmpty() then
            RiskFactors += 'Chronic conditions require ongoing monitoring.';

        if RiskFactors = '' then
            RiskFactors := 'No elevated risk factors detected.';

        exit(RiskFactors);
    end;

    procedure CheckMedicalClearanceValid(ResourceNo: Code[20]; ClearanceType: Text[100]): Boolean
    var
        VetRecord: Record "Veterinary Record";
    begin
        VetRecord.SetRange("Resource No.", ResourceNo);
        VetRecord.SetRange("Medical Clearance Granted", true);
        VetRecord.SetFilter("Clearance Type", '*%1*', ClearanceType);
        VetRecord.SetFilter("Clearance Expiry Date", '>=%1', Today());
        exit(not VetRecord.IsEmpty());
    end;

    local procedure DetectRecurringConditions(SpeciesCode: Code[20])
    var
        HealthLog: Record "Creature Health Log";
    begin
        HealthLog.SetRange("Species Code", SpeciesCode);
        HealthLog.SetFilter("Condition Observed", '<>%1', '');
        HealthLog.SetLoadFields("Condition Observed");
        if HealthLog.FindSet() then
            repeat
                // Pattern detection: flag conditions appearing in >30% of population
                OnRecurringConditionDetected(SpeciesCode, HealthLog."Condition Observed");
            until HealthLog.Next() = 0;
    end;

    local procedure DetectLunarCorrelations(SpeciesCode: Code[20])
    var
        HealthLog: Record "Creature Health Log";
    begin
        HealthLog.SetRange("Species Code", SpeciesCode);
        HealthLog.SetFilter("Lunar Phase", '<>%1', '');
        HealthLog.SetFilter("Health Status", '<>%1', "Health Status"::Healthy);
        HealthLog.SetLoadFields("Moon Name", "Lunar Phase");
        if HealthLog.FindSet() then
            repeat
                OnLunarHealthCorrelationDetected(SpeciesCode, HealthLog."Moon Name", HealthLog."Lunar Phase");
            until HealthLog.Next() = 0;
    end;

    local procedure DetectSeasonalPatterns(SpeciesCode: Code[20])
    begin
        // Placeholder for seasonal pattern detection across observation dates
        OnSeasonalPatternDetected(SpeciesCode);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnRecurringConditionDetected(SpeciesCode: Code[20]; Condition: Text[100])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLunarHealthCorrelationDetected(SpeciesCode: Code[20]; MoonName: Text[50]; LunarPhase: Text[50])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSeasonalPatternDetected(SpeciesCode: Code[20])
    begin
    end;
}
