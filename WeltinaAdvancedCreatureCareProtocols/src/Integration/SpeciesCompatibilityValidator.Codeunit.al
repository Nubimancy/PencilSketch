namespace Nubimancy.CreatureCare.Integration;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

codeunit 56003 "Species Compat. Validator"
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
        CreatureNotFoundErr: Label 'Creature %1 not found.', Comment = '%1 = Resource No.';
    begin
        if not Resource.Get(ResourceNo) then
            Error(CreatureNotFoundErr, ResourceNo);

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

        exit(true);
    end;

    local procedure CheckCompatibility(SpeciesA: Code[20]; SpeciesB: Code[20])
    var
        CompatMatrix: Record "Species Compatibility Matrix";
        NoCompatibilityDataErr: Label 'No compatibility data found for species %1 and %2. Cannot validate enclosure safety.', Comment = '%1 = Species A Code, %2 = Species B Code';
        SpeciesIncompatibleErr: Label '%1 incompatible with %2 (rating: Dangerous). Assign to separate enclosure.', Comment = '%1 = Species A Code, %2 = Species B Code';
        SpeciesMustBeSeparatedErr: Label '%1 must be separated from %2. Assign to separate enclosure.', Comment = '%1 = Species A Code, %2 = Species B Code';
    begin
        if SpeciesA = SpeciesB then
            exit; // Same species is always compatible

        // Check both directions in the matrix
        if not CompatMatrix.Get(SpeciesA, SpeciesB) then
            if not CompatMatrix.Get(SpeciesB, SpeciesA) then
                Error(NoCompatibilityDataErr, SpeciesA, SpeciesB);

        if CompatMatrix."Compatibility Rating" = "Compatibility Rating"::Dangerous then
            Error(SpeciesIncompatibleErr, SpeciesA, SpeciesB);

        if CompatMatrix."Compatibility Rating" = "Compatibility Rating"::Separated then
            Error(SpeciesMustBeSeparatedErr, SpeciesA, SpeciesB);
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
    begin
        if not SpeciesProfile.Get(SpeciesCode) then
            exit(false);

        // Endangered and Critical species cannot be harvested
        if SpeciesProfile."Conservation Priority" in
            ["Conservation Priority"::Endangered, "Conservation Priority"::Critical] then
            exit(false);

        exit(true);
    end;

    procedure GetSpeciesHealthSummary(SpeciesCode: Code[20]; var HealthyCount: Integer; var UnhealthyCount: Integer)
    var
        Resource: Record Resource;
    begin
        HealthyCount := 0;
        UnhealthyCount := 0;

        Resource.SetRange("Species Code", SpeciesCode);
        if Resource.FindSet() then
            repeat
                if Resource."Health Status" = "Health Status"::Healthy then
                    HealthyCount += 1
                else
                    if Resource."Health Status" <> "Health Status"::" " then
                        UnhealthyCount += 1;
            until Resource.Next() = 0;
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
