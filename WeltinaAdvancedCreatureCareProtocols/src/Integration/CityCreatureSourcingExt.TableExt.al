namespace Nubimancy.CreatureCare.Integration;

using Microsoft.Foundation.Address;

tableextension 56003 CityCreatureSourcingExt. extends "Country/Region"
{
    fields
    {
        field(56000; PTECreatureSourcingRegion; Boolean)
        {
            Caption = 'Creature Sourcing Region';
            ToolTip = 'Specifies whether this region is used as a creature sourcing area.';
            DataClassification = CustomerContent;
        }
        field(56001; PTENativeSpeciesCount; Integer)
        {
            Caption = 'Native Species Count';
            ToolTip = 'Specifies the number of native species found in this region.';
            DataClassification = CustomerContent;
        }
        field(56002; PTEConservationProgram; Boolean)
        {
            Caption = 'Conservation Program';
            ToolTip = 'Specifies whether this region has an active conservation program.';
            DataClassification = CustomerContent;
        }
        field(56003; PTESourcingRestrictions; Text[250])
        {
            Caption = 'Sourcing Restrictions';
            ToolTip = 'Specifies any restrictions on sourcing creatures from this region.';
            DataClassification = CustomerContent;
        }
    }
}
