namespace Nubimancy.CreatureCare.Integration;

using Microsoft.Projects.Resources;

tableextension 56002 ResourceExhibitionExt. extends Resource
{
    fields
    {
        field(56050; CreatureProfileRef.; Code[20])
        {
            Caption = 'Creature Profile Ref.';
            ToolTip = 'Specifies the creature profile reference for exhibition scheduling.';
            DataClassification = CustomerContent;
        }
        field(56051; AvailableforEvents; Boolean)
        {
            Caption = 'Available for Events';
            ToolTip = 'Specifies whether this creature is available for educational events and exhibitions.';
            DataClassification = CustomerContent;
        }
        field(56052; EventRestrictionNotes; Text[250])
        {
            Caption = 'Event Restriction Notes';
            ToolTip = 'Specifies any restrictions on this creature participating in events.';
            DataClassification = CustomerContent;
        }
    }
}
