namespace Nubimancy.Tournament.Arena;

using Nubimancy.CoreFoundation.Geographic;

tableextension 53000 "City - Arena Ext." extends City
{
    fields
    {
        field(53000; "Arena Facility Code"; Code[20])
        {
            Caption = 'Arena Facility Code';
            ToolTip = 'Specifies the arena facility associated with this city.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Arena Profile".Code;
        }
        field(53001; "Cultural Combat Rules"; Text[250])
        {
            Caption = 'Cultural Combat Rules';
            ToolTip = 'Specifies the cultural combat rules enforced in this city.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53002; "Restricted Techniques"; Text[250])
        {
            Caption = 'Restricted Techniques';
            ToolTip = 'Specifies combat techniques restricted in this city due to cultural rules.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53003; "Required Rituals"; Text[250])
        {
            Caption = 'Required Rituals';
            ToolTip = 'Specifies rituals required before combat in this city.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53004; "Combat Timing Constraints"; Text[250])
        {
            Caption = 'Combat Timing Constraints';
            ToolTip = 'Specifies timing constraints for combat (e.g., no combat on holy days).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
