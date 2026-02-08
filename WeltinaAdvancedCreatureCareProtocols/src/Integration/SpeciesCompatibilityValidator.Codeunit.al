namespace Nubimancy.CreatureCare.Integration;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

codeunit 56003 SpeciesCompat.Validator
{
    /// <summary>
    /// Validates enclosure assignments for species safety. Checks the species compatibility
    /// matrix to ensure creatures assigned to shared enclosures are compatible.
    /// Integrates with Multi-Habitat Management for habitat design validation.
    /// </summary>

    procedure ValidateEnclosureAssignment(ResourceNo: Code[20]; EnclosureSpeciesCodes: Text[250]): Boolean
    var
        Resource: Record Resource;
        CompatMatrix: Record "Species Compatibility Matrix";
        SpeciesCode: Code[20];
        ExistingSpecies: Text[250];
        Pos: Integer;
        ErrInfo: ErrorInfo;
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
        CreatureNotFoundErr: Label 'Creature %1 not found.', Comment = '%1 = Resource No.';
        OpenCreatureListLbl: Label 'Open Creature List';
    begin
        IntEvents.OnBeforeValidateEnclosureAssignment(ResourceNo, EnclosureSpeciesCodes, IsHandled);
        if IsHandled then
            exit(true);

        if not Resource.Get(ResourceNo) then begin
            ErrInfo.Title := 'Creature Not Found';
            ErrInfo.Message := StrSubstNo(CreatureNotFoundErr, ResourceNo);
            ErrInfo.DetailedMessage := 'The specified creature does not exist in the Resource master data. Verify the creature number before assigning to an enclosure.';
            ErrInfo.AddAction(OpenCreatureListLbl, Codeunit::"Species Compat. Validator", 'OpenCreatureList');
            Error(ErrInfo);
        end;

        SpeciesCode := Resource."Species Code";
        ExistingSpecies := EnclosureSpeciesCodes;

        // Check each existing species in the enclosure against the new creature
        while StrLen(ExistingSpecies) > 0 do begin
            Pos := StrPos(ExistingSpecies, ',');
            if Pos = 0 then begin
                CheckCompatibility(SpeciesCode, CopyStr(ExistingSpecies, 1, 20));
                ExistingSpecies := '';
            end else begin
                CheckCompatibility(SpeciesCode, CopyStr(ExistingSpecies, 1, Pos - 1));
                ExistingSpecies := CopyStr(ExistingSpecies, Pos + 1);
            end;
        end;

        IntEvents.OnAfterValidateEnclosureAssignment(ResourceNo, EnclosureSpeciesCodes, true);
        exit(true);
    end;

    local procedure CheckCompatibility(SpeciesA: Code[20]; SpeciesB: Code[20])
    var
        CompatMatrix: Record "Species Compatibility Matrix";
        ErrInfo: ErrorInfo;
        IntEvents: Codeunit IntegrationEvents;
        IsCompatible: Boolean;
        IsHandled: Boolean;
        NoCompatibilityDataErr: Label 'No compatibility data found for species %1 and %2. Cannot validate enclosure safety.', Comment = '%1 = Species A Code, %2 = Species B Code';
        SpeciesIncompatibleErr: Label '%1 incompatible with %2 (rating: Dangerous). Assign to separate enclosure.', Comment = '%1 = Species A Code, %2 = Species B Code';
        SpeciesMustBeSeparatedErr: Label '%1 must be separated from %2. Assign to separate enclosure.', Comment = '%1 = Species A Code, %2 = Species B Code';
        ViewCompatibilityMatrixLbl: Label 'View Compatibility Matrix';
        DefineCompatibilityLbl: Label 'Define Compatibility';
        CheckRequirementsLbl: Label 'Check Requirements';
    begin
        IntEvents.OnBeforeCheckCompatibility(SpeciesA, SpeciesB, IsCompatible, IsHandled);
        if IsHandled then
            exit;

        if SpeciesA = SpeciesB then
            exit; // Same species is always compatible

        // Check both directions in the matrix
        if not CompatMatrix.Get(SpeciesA, SpeciesB) then
            if not CompatMatrix.Get(SpeciesB, SpeciesA) then begin
                ErrInfo.Title := 'Compatibility Data Missing';
                ErrInfo.Message := StrSubstNo(NoCompatibilityDataErr, SpeciesA, SpeciesB);
                ErrInfo.DetailedMessage := 'No compatibility rating has been defined for this species pair. Define compatibility data before assigning creatures to shared enclosures.';
                ErrInfo.AddAction(ViewCompatibilityMatrixLbl, Codeunit::"Species Compat. Validator", 'ViewCompatibilityMatrix');
                ErrInfo.AddAction(DefineCompatibilityLbl, Codeunit::"Species Compat. Validator", 'DefineCompatibility');
                Error(ErrInfo);
            end;

        if CompatMatrix."Compatibility Rating" = "Compatibility Rating"::Dangerous then begin
            ErrInfo.Title := 'Dangerous Species Combination';
            ErrInfo.Message := StrSubstNo(SpeciesIncompatibleErr, SpeciesA, SpeciesB);
            ErrInfo.DetailedMessage := 'These species are marked as dangerous to cohabitate. Assign to separate enclosures to prevent injury or fatality.';
            ErrInfo.AddAction(ViewCompatibilityMatrixLbl, Codeunit::"Species Compat. Validator", 'ViewCompatibilityMatrix');
            ErrInfo.AddAction(CheckRequirementsLbl, Codeunit::"Species Compat. Validator", 'CheckEnclosureRequirements');
            Error(ErrInfo);
        end;

        if CompatMatrix."Compatibility Rating" = "Compatibility Rating"::Separated then begin
            ErrInfo.Title := 'Species Must Be Separated';
            ErrInfo.Message := StrSubstNo(SpeciesMustBeSeparatedErr, SpeciesA, SpeciesB);
            ErrInfo.DetailedMessage := 'These species require separate enclosures due to behavioral, dietary, or environmental incompatibility.';
            ErrInfo.AddAction(ViewCompatibilityMatrixLbl, Codeunit::"Species Compat. Validator", 'ViewCompatibilityMatrix');
            ErrInfo.AddAction(CheckRequirementsLbl, Codeunit::"Species Compat. Validator", 'CheckEnclosureRequirements');
            Error(ErrInfo);
        end;

        IsCompatible := true;
        IntEvents.OnAfterCheckCompatibility(SpeciesA, SpeciesB, IsCompatible);
    end;

    procedure GetCompatibilityRating(SpeciesA: Code[20]; SpeciesB: Code[20]): Enum "Compatibility Rating"
    var
        CompatMatrix: Record "Species Compatibility Matrix";
    begin
        if SpeciesA = SpeciesB then
            exit("Compatibility Rating"::Safe);

        if CompatMatrix.Get(SpeciesA, SpeciesB) then
            exit(CompatMatrix."Compatibility Rating");

        if CompatMatrix.Get(SpeciesB, SpeciesA) then
            exit(CompatMatrix."Compatibility Rating");

        exit("Compatibility Rating"::" ");
    end;

    procedure IsHarvestingAllowed(SpeciesCode: Code[20]): Boolean
    var
        SpeciesProfile: Record "Species Profile";
        IntEvents: Codeunit IntegrationEvents;
        IsAllowed: Boolean;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeIsHarvestingAllowed(SpeciesCode, IsAllowed, IsHandled);
        if IsHandled then
            exit(IsAllowed);

        if not SpeciesProfile.Get(SpeciesCode) then
            exit(false);

        // Endangered and Critical species cannot be harvested
        if SpeciesProfile."Conservation Priority" in
            ["Conservation Priority"::Endangered, "Conservation Priority"::Critical] then
            exit(false);

        IsAllowed := true;
        IntEvents.OnAfterIsHarvestingAllowed(SpeciesCode, IsAllowed);
        exit(IsAllowed);
    end;

    procedure GetSpeciesHealthSummary(SpeciesCode: Code[20]; var HealthyCount: Integer; var UnhealthyCount: Integer)
    var
        Resource: Record Resource;
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeGetSpeciesHealthSummary(SpeciesCode, IsHandled);
        if IsHandled then
            exit;

        HealthyCount := 0;
        UnhealthyCount := 0;

        Resource.SetRange("Species Code", SpeciesCode);
        Resource.SetLoadFields("Health Status");
        if Resource.FindSet() then
            repeat
                if Resource."Health Status" = "Health Status"::Healthy then
                    HealthyCount += 1
                else
                    if Resource."Health Status" <> "Health Status"::" " then
                        UnhealthyCount += 1;
            until Resource.Next() = 0;

        IntEvents.OnAfterGetSpeciesHealthSummary(SpeciesCode, HealthyCount, UnhealthyCount, 0);
    end;

    [IntegrationEvent(false, false)]
    procedure OnEnclosureAssignmentValidated(ResourceNo: Code[20]; EnclosureId: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnHarvestingQuotaRequested(SpeciesCode: Code[20]; var AllowedQuota: Integer)
    begin
    end;
}
