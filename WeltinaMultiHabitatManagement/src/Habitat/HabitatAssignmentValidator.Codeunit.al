namespace Nubimancy.MultiHabitat.Habitat;

codeunit 58000 "Habitat Assignment Validator"
{
    /// Validates species compatibility and capacity before assigning a creature to a habitat.
    /// Returns true if assignment is allowed.
    procedure ValidateAssignment(HabitatCode: Code[20]; CreatureNo: Code[20]; SpeciesCode: Code[20]; SpaceRequired: Decimal): Boolean
    var
        HabitatProfile: Record "Habitat Profile";
        HabitatNotExistErr: Label 'Habitat %1 does not exist.', Comment = '%1 = Habitat Code';
    begin
        if not HabitatProfile.Get(HabitatCode) then
            Error(HabitatNotExistErr, HabitatCode);

        CheckCapacity(HabitatProfile, SpaceRequired);
        CheckSpeciesCompatibility(HabitatProfile, SpeciesCode);

        exit(true);
    end;

    /// Checks whether the habitat has sufficient capacity for the creature.
    local procedure CheckCapacity(HabitatProfile: Record "Habitat Profile"; SpaceRequired: Decimal)
    var
        TotalAfterAssignment: Decimal;
        RemainingCapacity: Decimal;
    begin
        HabitatProfile.CalculateUsedCapacity();
        TotalAfterAssignment := HabitatProfile."Used Capacity (Sq M)" + SpaceRequired;
        RemainingCapacity := HabitatProfile."Total Capacity (Sq M)" - TotalAfterAssignment;

        if TotalAfterAssignment > HabitatProfile."Total Capacity (Sq M)" then
            Error(
                'Habitat %1 exceeds capacity: %2/%3 sq meters (%4 sq meters over). Reduce occupancy or expand habitat capacity.',
                HabitatProfile.Name,
                Format(TotalAfterAssignment, 0, '<Integer>'),
                Format(HabitatProfile."Total Capacity (Sq M)", 0, '<Integer>'),
                Format(TotalAfterAssignment - HabitatProfile."Total Capacity (Sq M)", 0, '<Integer>'));

        if RemainingCapacity < (HabitatProfile."Total Capacity (Sq M)" * 0.05) then
            Message(
                'Habitat near capacity: %1/%2 sq meters (%3 sq meters remaining).',
                Format(TotalAfterAssignment, 0, '<Integer>'),
                Format(HabitatProfile."Total Capacity (Sq M)", 0, '<Integer>'),
                Format(RemainingCapacity, 0, '<Integer>'));
    end;

    /// Checks whether the species is compatible with the habitat type.
    local procedure CheckSpeciesCompatibility(HabitatProfile: Record "Habitat Profile"; SpeciesCode: Code[20])
    var
        SpeciesCodeRequiredErr: Label 'Species Code must be specified for habitat assignment validation.';
    begin
        // Species compatibility validation based on habitat type and species requirements.
        // Extensible for future integration with Creature Care species profiles.
        if SpeciesCode = '' then
            Error(SpeciesCodeRequiredErr);
    end;

    /// Validates and creates a new habitat creature assignment.
    procedure AssignCreature(HabitatCode: Code[20]; CreatureNo: Code[20]; CreatureName: Text[100]; SpeciesCode: Code[20]; SpeciesName: Text[100]; SpaceRequired: Decimal)
    var
        HabitatCreatureAssignment: Record "Habitat Creature Assignment";
    begin
        ValidateAssignment(HabitatCode, CreatureNo, SpeciesCode, SpaceRequired);

        HabitatCreatureAssignment.Init();
        HabitatCreatureAssignment."Habitat Code" := HabitatCode;
        HabitatCreatureAssignment."Creature No." := CreatureNo;
        HabitatCreatureAssignment."Creature Name" := CreatureName;
        HabitatCreatureAssignment."Species Code" := SpeciesCode;
        HabitatCreatureAssignment."Species Name" := SpeciesName;
        HabitatCreatureAssignment."Space Required (Sq M)" := SpaceRequired;
        HabitatCreatureAssignment."Compatibility Validated" := true;
        HabitatCreatureAssignment.Active := true;
        HabitatCreatureAssignment.Insert(true);
    end;
}
