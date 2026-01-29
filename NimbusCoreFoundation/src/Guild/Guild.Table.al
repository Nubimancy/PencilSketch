namespace Nubimancy.CoreFoundation.Guild;

using Nubimancy.CoreFoundation.Geographic;

table 80010 Guild
{
    Caption = 'Guild';
    DataClassification = CustomerContent;
    DrillDownPageId = "Guild List";
    LookupPageId = "Guild List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the name of the guild.';
        }
        field(3; "Guild Type"; Enum "Guild Type")
        {
            Caption = 'Guild Type';
            ToolTip = 'Specifies the type of guild (Professional, Craft, Service, Military).';
        }
        field(10; "City Code"; Code[20])
        {
            Caption = 'City Code';
            TableRelation = City.Code;
            ToolTip = 'Specifies the city where this guild is headquartered.';
        }
        field(11; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the realm this guild operates in.';
        }
        field(20; "Established Date"; Date)
        {
            Caption = 'Established Date';
            ToolTip = 'Specifies when this guild was officially established.';
        }
        field(30; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the guild and its purpose.';
        }
        field(40; "Active Members"; Integer)
        {
            Caption = 'Active Members';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Guild Member" where("Guild Code" = field(Code), Status = const(Active)));
            ToolTip = 'Specifies the number of active members in this guild.';
        }
        field(50; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = " ",Active,Inactive,Suspended;
            OptionCaption = ' ,Active,Inactive,Suspended';
            ToolTip = 'Specifies the current operational status of the guild.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(TypeKey; "Guild Type")
        {
        }
        key(CityKey; "City Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Name, "Guild Type")
        {
        }
    }
}
