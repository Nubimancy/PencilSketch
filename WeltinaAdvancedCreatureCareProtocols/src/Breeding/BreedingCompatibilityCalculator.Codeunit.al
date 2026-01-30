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
    begin
        if not SpeciesProfile.Get(SpeciesCode) then
            Error('Species %1 not found.', SpeciesCode);

        if not ResourceA.Get(ParentANo) then
            Error('Creature %1 not found.', ParentANo);
        if not ResourceB.Get(ParentBNo) then
            Error('Creature %1 not found.', ParentBNo);

        // Check breeding age eligibility
        if not LifecycleEngine.IsBreedingEligibleByAge(ResourceA) then
            Error('Creature %1 has not reached breeding age for species %2.', ParentANo, SpeciesCode);
        if not LifecycleEngine.IsBreedingEligibleByAge(ResourceB) then
            Error('Creature %1 has not reached breeding age for species %2.', ParentBNo, SpeciesCode);

        // Check medical clearance (exam within 30 days)
        if not HealthRiskAssessor.CheckMedicalClearanceValid(ParentANo, 'breeding') then
            Error('Medical clearance required for %1. Schedule veterinary examination before breeding.', ParentANo);
        if not HealthRiskAssessor.CheckMedicalClearanceValid(ParentBNo, 'breeding') then
            Error('Medical clearance required for %1. Schedule veterinary examination before breeding.', ParentBNo);

        // Check genetic diversity threshold
        DiversityScore := CalculateGeneticDiversity(ParentANo, ParentBNo, SpeciesCode);
        if DiversityScore < SpeciesProfile."Genetic Diversity Threshold" then
            Error('Genetic diversity below minimum threshold (%1). Select different mate to maintain population health.', SpeciesProfile."Genetic Diversity Threshold");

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
