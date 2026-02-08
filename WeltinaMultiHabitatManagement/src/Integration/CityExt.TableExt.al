namespace Nubimancy.MultiHabitat.Integration;

using Nubimancy.CoreFoundation.Geographic;

tableextension 58000 CityExt. extends City
{
    fields
    {
        field(58000; EducationalInstitution; Boolean)
        {
            Caption = 'Educational Institution';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this city hosts an educational institution for habitat programs.';
        }
        field(58001; InstitutionName; Text[100])
        {
            Caption = 'Institution Name';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the name of the educational institution in this city.';
        }
        field(58002; InstitutionType; Text[50])
        {
            Caption = 'Institution Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the type of educational institution (e.g., Academy, University, School).';
        }
        field(58010; WardenTerritoryRegion; Code[20])
        {
            Caption = 'Warden Territory Region';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Warden territory region this city belongs to.';
        }
        field(58011; WardenOutpost; Boolean)
        {
            Caption = 'Warden Outpost';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this city serves as a Warden outpost.';
        }
    }
}
