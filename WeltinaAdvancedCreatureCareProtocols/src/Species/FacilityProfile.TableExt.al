namespace Nubimancy.CreatureCare.Species;

using Nubimancy.Exhibition.Facility;

/// <summary>
/// Extends FacilityProfile with creature care habitat fields.
/// Adds habitat type, climate control, capacity, and species compatibility group
/// so that facility records carry the data needed for enclosure assignment validation.
/// </summary>
tableextension 56040 WeltinaFacilityProfile extends FacilityProfile
{
    fields
    {
        field(56040; HabitatType; Code[20])
        {
            Caption = 'Habitat Type';
            ToolTip = 'Specifies the habitat type classification for this facility (e.g., AQUATIC, FOREST, ARID).';
            DataClassification = CustomerContent;
        }
        field(56041; ClimateControlEnabled; Boolean)
        {
            Caption = 'Climate Control Enabled';
            ToolTip = 'Specifies whether this facility has active climate control systems for creature welfare.';
            DataClassification = CustomerContent;
        }
        field(56042; MaxCreatureCapacity; Integer)
        {
            Caption = 'Max Creature Capacity';
            ToolTip = 'Specifies the maximum number of creatures this facility can safely house at one time.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(56043; SpeciesCompatibilityGroupCode; Code[20])
        {
            Caption = 'Species Compatibility Group';
            ToolTip = 'Specifies the species compatibility group code that governs which species can cohabit in this facility.';
            DataClassification = CustomerContent;
        }
    }
}
