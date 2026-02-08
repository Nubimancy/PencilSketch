namespace Nubimancy.CreatureCare.Breeding;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;
using Nubimancy.CreatureCare.Veterinary;
using Nubimancy.CreatureCare.Tracking;

codeunit 56002 BreedingCompat.Calculator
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
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCalculateGeneticDiversity(ParentANo, ParentBNo, DiversityScore, IsHandled);
        if IsHandled then
            exit(DiversityScore);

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

        IntEvents.OnAfterCalculateGeneticDiversity(ParentANo, ParentBNo, DiversityScore);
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
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
        ErrInfo: ErrorInfo;
        SpeciesNotFoundErr: Label 'Species %1 not found.', Comment = '%1 = Species Code';
        CreatureNotFoundErr: Label 'Creature %1 not found.', Comment = '%1 = Creature No.';
        CreatureNotBreedingAgeErr: Label 'Creature %1 has not reached breeding age for species %2.', Comment = '%1 = Creature No., %2 = Species Code';
        MedicalClearanceRequiredErr: Label 'Medical clearance required for %1. Schedule veterinary examination before breeding.', Comment = '%1 = Creature No.';
        GeneticDiversityBelowThresholdErr: Label 'Genetic diversity below minimum threshold (%1). Select different mate to maintain population health.', Comment = '%1 = Genetic Diversity Threshold';
        OpenSpeciesListLbl: Label 'Open Species List';
        CreateSpeciesLbl: Label 'Create Species';
        OpenCreatureListLbl: Label 'Open Creature List';
        ViewHealthRecordsLbl: Label 'View Health Records';
        RequestClearanceLbl: Label 'Request Clearance';
        ViewCompatibilityMatrixLbl: Label 'View Compatibility Matrix';
        CheckRequirementsLbl: Label 'Check Requirements';
    begin
        IntEvents.OnBeforeValidateBreedingPair(ParentANo, ParentBNo, SpeciesCode, IsHandled);
        if IsHandled then
            exit(true);

        if not SpeciesProfile.Get(SpeciesCode) then begin
            ErrInfo.Title := 'Species Not Found';
            ErrInfo.Message := StrSubstNo(SpeciesNotFoundErr, SpeciesCode);
            ErrInfo.DetailedMessage := 'The specified species code does not exist in the Species Profile master data. Verify the species code or create a new species profile.';
            ErrInfo.AddAction(OpenSpeciesListLbl, Codeunit::"Species Compat. Validator", 'OpenSpeciesList');
            ErrInfo.AddAction(CreateSpeciesLbl, Codeunit::"Species Compat. Validator", 'CreateSpecies');
            Error(ErrInfo);
        end;

        if not ResourceA.Get(ParentANo) then begin
            ErrInfo.Title := 'Creature Not Found';
            ErrInfo.Message := StrSubstNo(CreatureNotFoundErr, ParentANo);
            ErrInfo.DetailedMessage := 'The specified creature (Parent A) does not exist in the Resource master data. Verify the creature number.';
            ErrInfo.AddAction(OpenCreatureListLbl, Codeunit::"Species Compat. Validator", 'OpenCreatureList');
            Error(ErrInfo);
        end;
        if not ResourceB.Get(ParentBNo) then begin
            ErrInfo.Title := 'Creature Not Found';
            ErrInfo.Message := StrSubstNo(CreatureNotFoundErr, ParentBNo);
            ErrInfo.DetailedMessage := 'The specified creature (Parent B) does not exist in the Resource master data. Verify the creature number.';
            ErrInfo.AddAction(OpenCreatureListLbl, Codeunit::"Species Compat. Validator", 'OpenCreatureList');
            Error(ErrInfo);
        end;

        // Check breeding age eligibility
        if not LifecycleEngine.IsBreedingEligibleByAge(ResourceA) then begin
            ErrInfo.Title := 'Breeding Age Not Met';
            ErrInfo.Message := StrSubstNo(CreatureNotBreedingAgeErr, ParentANo, SpeciesCode);
            ErrInfo.DetailedMessage := 'Parent A has not reached the minimum breeding age for this species. Wait for creature maturity or select a different mate.';
            ErrInfo.AddAction(CheckRequirementsLbl, Codeunit::"Species Compat. Validator", 'CheckBreedingRequirements');
            Error(ErrInfo);
        end;
        if not LifecycleEngine.IsBreedingEligibleByAge(ResourceB) then begin
            ErrInfo.Title := 'Breeding Age Not Met';
            ErrInfo.Message := StrSubstNo(CreatureNotBreedingAgeErr, ParentBNo, SpeciesCode);
            ErrInfo.DetailedMessage := 'Parent B has not reached the minimum breeding age for this species. Wait for creature maturity or select a different mate.';
            ErrInfo.AddAction(CheckRequirementsLbl, Codeunit::"Species Compat. Validator", 'CheckBreedingRequirements');
            Error(ErrInfo);
        end;

        // Check medical clearance (exam within 30 days)
        if not HealthRiskAssessor.CheckMedicalClearanceValid(ParentANo, 'breeding') then begin
            ErrInfo.Title := 'Medical Clearance Required';
            ErrInfo.Message := StrSubstNo(MedicalClearanceRequiredErr, ParentANo);
            ErrInfo.DetailedMessage := 'Parent A requires a valid medical clearance (veterinary exam within 30 days) before breeding can proceed.';
            ErrInfo.AddAction(ViewHealthRecordsLbl, Codeunit::"Species Compat. Validator", 'ViewHealthRecords');
            ErrInfo.AddAction(RequestClearanceLbl, Codeunit::"Species Compat. Validator", 'RequestMedicalClearance');
            Error(ErrInfo);
        end;
        if not HealthRiskAssessor.CheckMedicalClearanceValid(ParentBNo, 'breeding') then begin
            ErrInfo.Title := 'Medical Clearance Required';
            ErrInfo.Message := StrSubstNo(MedicalClearanceRequiredErr, ParentBNo);
            ErrInfo.DetailedMessage := 'Parent B requires a valid medical clearance (veterinary exam within 30 days) before breeding can proceed.';
            ErrInfo.AddAction(ViewHealthRecordsLbl, Codeunit::"Species Compat. Validator", 'ViewHealthRecords');
            ErrInfo.AddAction(RequestClearanceLbl, Codeunit::"Species Compat. Validator", 'RequestMedicalClearance');
            Error(ErrInfo);
        end;

        // Check genetic diversity threshold
        DiversityScore := CalculateGeneticDiversity(ParentANo, ParentBNo, SpeciesCode);
        if DiversityScore < SpeciesProfile."Genetic Diversity Threshold" then begin
            ErrInfo.Title := 'Genetic Diversity Too Low';
            ErrInfo.Message := StrSubstNo(GeneticDiversityBelowThresholdErr, SpeciesProfile."Genetic Diversity Threshold");
            ErrInfo.DetailedMessage := StrSubstNo('Current genetic diversity score (%1) is below the minimum threshold (%2). Select a different mate to maintain healthy genetic variation in the population.', DiversityScore, SpeciesProfile."Genetic Diversity Threshold");
            ErrInfo.AddAction(ViewCompatibilityMatrixLbl, Codeunit::"Species Compat. Validator", 'ViewCompatibilityMatrix');
            ErrInfo.AddAction(CheckRequirementsLbl, Codeunit::"Species Compat. Validator", 'CheckBreedingRequirements');
            Error(ErrInfo);
        end;

        IntEvents.OnAfterValidateBreedingPair(ParentANo, ParentBNo, SpeciesCode, true);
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
