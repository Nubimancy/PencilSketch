namespace Nubimancy.CreatureCare.Breeding;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;
using Nubimancy.CreatureCare.Veterinary;
using Nubimancy.CreatureCare.Tracking;

codeunit 56002 "Breeding Compat. Calculator"
{
    /// <summary>
    /// Calculates genetic diversity scores and validates breeding compatibility
    /// for mating pair recommendations. Enforces minimum diversity thresholds
    /// and medical clearance requirements before allowing breeding.
    /// </summary>

    procedure CalculateGeneticDiversity(ParentANo: Code[20]; ParentBNo: Code[20]; SpeciesCode: Code[20]): Decimal
    var
        BreedingRecord: Record "Breeding Record";
        SharedAncestorCount: Integer;
        DiversityScore: Decimal;
    begin
        // Check how many times these parents or their ancestors have been paired
        BreedingRecord.SetRange("Species Code", SpeciesCode);
        BreedingRecord.SetRange("Parent A Resource No.", ParentANo);
        SharedAncestorCount += BreedingRecord.Count();

        BreedingRecord.Reset();
        BreedingRecord.SetRange("Species Code", SpeciesCode);
        BreedingRecord.SetRange("Parent B Resource No.", ParentANo);
        SharedAncestorCount += BreedingRecord.Count();

        BreedingRecord.Reset();
        BreedingRecord.SetRange("Species Code", SpeciesCode);
        BreedingRecord.SetRange("Parent A Resource No.", ParentBNo);
        SharedAncestorCount += BreedingRecord.Count();

        BreedingRecord.Reset();
        BreedingRecord.SetRange("Species Code", SpeciesCode);
        BreedingRecord.SetRange("Parent B Resource No.", ParentBNo);
        SharedAncestorCount += BreedingRecord.Count();

        // Higher shared ancestry reduces diversity score
        DiversityScore := 1.0 - (SharedAncestorCount * 0.05);
        if DiversityScore < 0 then
            DiversityScore := 0;

        exit(DiversityScore);
    end;

    procedure ValidateBreedingPair(ParentANo: Code[20]; ParentBNo: Code[20]; SpeciesCode: Code[20]): Boolean
    var
        SpeciesProfile: Record "Species Profile";
        HealthRiskAssessor: Codeunit "Health Risk Assessor";
        LifecycleEngine: Codeunit "Creature Lifecycle Engine";
        ResourceA: Record Resource;
        ResourceB: Record Resource;
        DiversityScore: Decimal;
        SpeciesNotFoundErr: Label 'Species %1 not found.', Comment = '%1 = Species Code';
        CreatureNotFoundErr: Label 'Creature %1 not found.', Comment = '%1 = Creature No.';
        CreatureNotBreedingAgeErr: Label 'Creature %1 has not reached breeding age for species %2.', Comment = '%1 = Creature No., %2 = Species Code';
        MedicalClearanceRequiredErr: Label 'Medical clearance required for %1. Schedule veterinary examination before breeding.', Comment = '%1 = Creature No.';
        GeneticDiversityBelowThresholdErr: Label 'Genetic diversity below minimum threshold (%1). Select different mate to maintain population health.', Comment = '%1 = Genetic Diversity Threshold';
    begin
        if not SpeciesProfile.Get(SpeciesCode) then
            Error(SpeciesNotFoundErr, SpeciesCode);

        if not ResourceA.Get(ParentANo) then
            Error(CreatureNotFoundErr, ParentANo);
        if not ResourceB.Get(ParentBNo) then
            Error(CreatureNotFoundErr, ParentBNo);

        // Check breeding age eligibility
        if not LifecycleEngine.IsBreedingEligibleByAge(ResourceA) then
            Error(CreatureNotBreedingAgeErr, ParentANo, SpeciesCode);
        if not LifecycleEngine.IsBreedingEligibleByAge(ResourceB) then
            Error(CreatureNotBreedingAgeErr, ParentBNo, SpeciesCode);

        // Check medical clearance (exam within 30 days)
        if not HealthRiskAssessor.CheckMedicalClearanceValid(ParentANo, 'breeding') then
            Error(MedicalClearanceRequiredErr, ParentANo);
        if not HealthRiskAssessor.CheckMedicalClearanceValid(ParentBNo, 'breeding') then
            Error(MedicalClearanceRequiredErr, ParentBNo);

        // Check genetic diversity threshold
        DiversityScore := CalculateGeneticDiversity(ParentANo, ParentBNo, SpeciesCode);
        if DiversityScore < SpeciesProfile."Genetic Diversity Threshold" then
            Error(GeneticDiversityBelowThresholdErr, SpeciesProfile."Genetic Diversity Threshold");

        exit(true);
    end;

    procedure CalculateExpectedHatchDate(SpeciesCode: Code[20]; MatingDate: Date): Date
    var
        SpeciesProfile: Record "Species Profile";
    begin
        if not SpeciesProfile.Get(SpeciesCode) then
            exit(0D);
        exit(MatingDate + SpeciesProfile."Gestation Period (Days)");
    end;
}
