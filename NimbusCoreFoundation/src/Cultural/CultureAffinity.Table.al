namespace Nubimancy.CoreFoundation.Cultural;

table 80020 "Culture Affinity"
{
    Caption = 'Culture Affinity';
    DataClassification = CustomerContent;
    DrillDownPageId = "Commerce Rule List";
    LookupPageId = "Commerce Rule List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this cultural affinity classification.';
        }
        field(10; "Cultural Affinity"; Enum "Cultural Affinity")
        {
            Caption = 'Cultural Affinity';
            ToolTip = 'Specifies the cultural affinity type.';
        }
        field(20; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the realm this cultural affinity applies to.';
        }
        field(21; "City Code"; Code[20])
        {
            Caption = 'City Code';
            TableRelation = City.Code;
            ToolTip = 'Specifies the city this cultural affinity applies to. If blank, applies to the entire realm.';
        }
        field(30; "Business Etiquette Notes"; Text[250])
        {
            Caption = 'Business Etiquette Notes';
            ToolTip = 'Specifies cultural business etiquette requirements relevant to commerce.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(RealmKey; "Country/Region Code", "City Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Cultural Affinity")
        {
        }
    }
}
