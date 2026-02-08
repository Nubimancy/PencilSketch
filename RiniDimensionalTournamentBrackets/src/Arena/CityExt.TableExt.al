namespace Nubimancy.Tournament.Arena;

using Nubimancy.CoreFoundation.Geographic;

tableextension 53000 CityArenaExt extends City
{
    fields
    {
        field(53000; PTEArenaFacilityCode; Code[20])
        {
            Caption = 'Arena Facility Code';
            ToolTip = 'Specifies the arena facility associated with this city.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = ArenaProfile.Code;
        }
        field(53001; PTECulturalCombatRules; Text[250])
        {
            Caption = 'Cultural Combat Rules';
            ToolTip = 'Specifies the cultural combat rules enforced in this city.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53002; PTERestrictedTechniques; Text[250])
        {
            Caption = 'Restricted Techniques';
            ToolTip = 'Specifies combat techniques restricted in this city due to cultural rules.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53003; PTERequiredRituals; Text[250])
        {
            Caption = 'Required Rituals';
            ToolTip = 'Specifies rituals required before combat in this city.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53004; PTECombatTimingConstraints; Text[250])
        {
            Caption = 'Combat Timing Constraints';
            ToolTip = 'Specifies timing constraints for combat (e.g., no combat on holy days).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
