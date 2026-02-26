namespace Nubimancy.Tournament.Arena;

using Nubimancy.Exhibition.Facility;

/// <summary>
/// Extends FacilityProfile with arena-specific combat capability and hazard fields
/// used when assigning facilities to dimensional tournament events.
/// </summary>
tableextension 53043 RiniFacilityProfile extends FacilityProfile
{
    fields
    {
        field(53043; PTEArenaHazardRating; Integer)
        {
            Caption = 'Arena Hazard Rating';
            ToolTip = 'Specifies the arena hazard rating (1 = minimal, 10 = extreme) used for fighter safety assessments.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 1;
            MaxValue = 10;
        }
        field(53044; PTEPortalAccessEnabled; Boolean)
        {
            Caption = 'Portal Access Enabled';
            ToolTip = 'Specifies whether this facility has an active portal access point for dimensional transport.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53045; PTEUnderwaterCombatCapable; Boolean)
        {
            Caption = 'Underwater Combat Capable';
            ToolTip = 'Specifies whether this facility supports underwater or aquatic combat arenas.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
