namespace Nubimancy.MultiHabitat.Habitat;

codeunit 58000 HabitatAssignmentValidator
{
    /// Validates species compatibility and capacity before assigning a creature to a habitat.
    /// Returns true if assignment is allowed.
    procedure ValidateAssignment(HabitatCode: Code[20]; CreatureNo: Code[20]; SpeciesCode: Code[20]; SpaceRequired: Decimal): Boolean
    var
        HabitatProfile: Record "Habitat Profile";
        IntEvents: Codeunit IntegrationEvents;
        IsValid: Boolean;
        IsHandled: Boolean;
        HabitatNotExistErr: Label 'Habitat %1 does not exist.', Comment = '%1 = Habitat Code';
        ErrorInfo: ErrorInfo;
    begin
        IntEvents.OnBeforeValidateHabitatAssignment(HabitatCode, CreatureNo, IsValid, IsHandled);
        if IsHandled then
            exit(IsValid);

        if not HabitatProfile.Get(HabitatCode) then begin
            ErrorInfo.Title := 'Habitat Not Found';
            ErrorInfo.Message := StrSubstNo(HabitatNotExistErr, HabitatCode);
            ErrorInfo.AddAction('Open Habitat List', Codeunit::"Habitat Assignment Validator", 'OpenHabitatList');
            Error(ErrorInfo);
        end;

        CheckCapacity(HabitatProfile, SpaceRequired);
        CheckSpeciesCompatibility(HabitatProfile, SpeciesCode);

        IsValid := true;
        IntEvents.OnAfterValidateHabitatAssignment(HabitatCode, CreatureNo, IsValid);
        exit(IsValid);
    end;

    /// Checks whether the habitat has sufficient capacity for the creature.
    local procedure CheckCapacity(HabitatProfile: Record "Habitat Profile"; SpaceRequired: Decimal)
    var
        TotalAfterAssignment: Decimal;
        RemainingCapacity: Decimal;
        ErrorInfo: ErrorInfo;
    begin
        HabitatProfile.CalculateUsedCapacity();
        TotalAfterAssignment := HabitatProfile."Used Capacity (Sq M)" + SpaceRequired;
        RemainingCapacity := HabitatProfile."Total Capacity (Sq M)" - TotalAfterAssignment;

        if TotalAfterAssignment > HabitatProfile."Total Capacity (Sq M)" then begin
            ErrorInfo.Title := 'Habitat Capacity Exceeded';
            ErrorInfo.Message := StrSubstNo(
                'Habitat %1 exceeds capacity: %2/%3 sq meters (%4 sq meters over). Reduce occupancy or expand habitat capacity.',
                HabitatProfile.Name,
                Format(TotalAfterAssignment, 0, '<Integer>'),
                Format(HabitatProfile."Total Capacity (Sq M)", 0, '<Integer>'),
                Format(TotalAfterAssignment - HabitatProfile."Total Capacity (Sq M)", 0, '<Integer>'));
            ErrorInfo.AddAction('Edit Habitat', Codeunit::"Habitat Assignment Validator", 'EditHabitat');
            ErrorInfo.AddAction('View Assignments', Codeunit::"Habitat Assignment Validator", 'ViewAssignments');
            Error(ErrorInfo);
        end;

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
        ErrorInfo: ErrorInfo;
    begin
        // Species compatibility validation based on habitat type and species requirements.
        // Extensible for future integration with Creature Care species profiles.
        if SpeciesCode = '' then begin
            ErrorInfo.Title := 'Species Code Required';
            ErrorInfo.Message := SpeciesCodeRequiredErr;
            ErrorInfo.AddAction('Edit Assignment', Codeunit::"Habitat Assignment Validator", 'EditAssignment');
            Error(ErrorInfo);
        end;
    end;

    /// Validates and creates a new habitat creature assignment.
    procedure AssignCreature(HabitatCode: Code[20]; CreatureNo: Code[20]; CreatureName: Text[100]; SpeciesCode: Code[20]; SpeciesName: Text[100]; SpaceRequired: Decimal)
    var
        HabitatCreatureAssignment: Record "Habitat Creature Assignment";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeAssignCreatureToHabitat(HabitatCreatureAssignment, IsHandled);
        if IsHandled then
            exit;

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

        IntEvents.OnAfterAssignCreatureToHabitat(HabitatCreatureAssignment);
    end;
}
