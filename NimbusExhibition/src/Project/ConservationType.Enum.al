namespace Nubimancy.Exhibition.Project;

enum 82031 ConservationType
{
    Extensible = true;
    Caption = 'Conservation Type';

    value(0; SpeciesProtection)
    {
        Caption = 'Species Protection';
    }
    value(1; HabitatRestoration)
    {
        Caption = 'Habitat Restoration';
    }
    value(2; BreedingProgram)
    {
        Caption = 'Breeding Program';
    }
    value(3; MedicalCare)
    {
        Caption = 'Medical Care';
    }
    value(4; PublicEducation)
    {
        Caption = 'Public Education';
    }
}
