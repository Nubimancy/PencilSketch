namespace Nubimancy.MultiHabitat.Habitat;

using Nubimancy.CoreFoundation.Geographic;

/// <summary>
/// Extends City with habitat corridor and conservation zone fields.
/// Adds conservation priority zone flag, habitat corridor status, and biodiversity rating
/// so that city records carry the geographic conservation data needed for
/// multi-habitat corridor planning and wildlife population analysis.
/// </summary>
tableextension 58040 WeltinaCity extends City
{
    fields
    {
        field(58040; ConservationPriorityZone; Boolean)
        {
            Caption = 'Conservation Priority Zone';
            ToolTip = 'Specifies whether this city is located within a designated conservation priority zone.';
            DataClassification = CustomerContent;
        }
        field(58041; HabitatCorridorActive; Boolean)
        {
            Caption = 'Habitat Corridor Active';
            ToolTip = 'Specifies whether an active habitat corridor passes through or originates from this city.';
            DataClassification = CustomerContent;
        }
        field(58042; BiodiversityRating; Integer)
        {
            Caption = 'Biodiversity Rating';
            ToolTip = 'Specifies the biodiversity rating for this city on a scale of 0 to 100, where 100 represents maximum biodiversity.';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
    }
}
