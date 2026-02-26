namespace Nubimancy.CreatureCare.Species;

using Nubimancy.Exhibition.Facility;

/// <summary>
/// Extends FacilityType with creature care facility classifications.
/// Adds NaturalHabitat, QuarantineZone, and BreedingEnclosure values
/// so that facility records can be typed for Weltina's specialised enclosure management workflows.
/// </summary>
enumextension 56003 WeltinaFacilityTypes extends FacilityType
{
    /// <summary>
    /// A facility designed to replicate the creature's natural environment.
    /// </summary>
    value(56003; NaturalHabitat)
    {
        Caption = 'Natural Habitat';
    }
    /// <summary>
    /// A facility used to isolate newly arrived or potentially ill creatures.
    /// </summary>
    value(56004; QuarantineZone)
    {
        Caption = 'Quarantine Zone';
    }
    /// <summary>
    /// A controlled facility dedicated to managed breeding programs.
    /// </summary>
    value(56005; BreedingEnclosure)
    {
        Caption = 'Breeding Enclosure';
    }
}
