namespace Nubimancy.CoreFoundation.Cultural;

table 80022 CulturalTradition
{
    Caption = 'Cultural Tradition';
    DataClassification = CustomerContent;
    DrillDownPageId = "Cultural Tradition List";
    LookupPageId = "Cultural Tradition List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the code for this cultural tradition.';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this cultural fighting tradition.';
        }
        field(10; Country/RegionCode; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the realm (country/region) this cultural tradition originates from. If blank, applies to multiple realms.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(RealmKey; "Country/Region Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Country/Region Code")
        {
        }
    }
}
