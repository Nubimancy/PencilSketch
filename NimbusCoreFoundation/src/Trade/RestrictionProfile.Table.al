namespace Nubimancy.CoreFoundation.Trade;

table 80032 "Restriction Profile"
{
    Caption = 'Restriction Profile';
    DataClassification = CustomerContent;
    DrillDownPageId = "Restriction Profile List";
    LookupPageId = "Restriction Profile List";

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
            ToolTip = 'Specifies a description of this cross-kingdom restriction profile.';
        }
        field(10; "Country/Region Filter"; Code[10])
        {
            Caption = 'Country/Region Filter';
            FieldClass = FlowFilter;
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the realm filter for viewing restrictions under this profile.';
        }
        field(20; "Active Restrictions"; Integer)
        {
            Caption = 'Active Restrictions';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Trade Restriction" where("Country/Region Code" = field("Country/Region Filter"), Active = const(true)));
            ToolTip = 'Specifies the number of active restrictions for the filtered realm.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description)
        {
        }
    }
}
