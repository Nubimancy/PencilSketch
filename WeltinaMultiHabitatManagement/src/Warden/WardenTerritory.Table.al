namespace Nubimancy.MultiHabitat.Warden;

table 58006 WardenTerritory
{
    Caption = 'Warden Territory';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the unique code for this territory.';
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the name of the Warden territory.';
        }
        field(3; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this territory.';
        }
        field(10; RegionCode; Code[20])
        {
            Caption = 'Region Code';
            ToolTip = 'Specifies the geographic region code for this territory.';
        }
        field(11; Country/RegionCode; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the realm this territory belongs to.';
        }
        field(20; SpeciesExpertiseRequired; Text[250])
        {
            Caption = 'Species Expertise Required';
            ToolTip = 'Specifies the species expertise needed for operations in this territory.';
        }
        field(21; TerrainType; Text[50])
        {
            Caption = 'Terrain Type';
            ToolTip = 'Specifies the dominant terrain type of this territory.';
        }
        field(22; ClimateZone; Text[50])
        {
            Caption = 'Climate Zone';
            ToolTip = 'Specifies the climate zone of this territory.';
        }
        field(30; ActiveWardens; Integer)
        {
            Caption = 'Active Wardens';
            Editable = false;
            ToolTip = 'Specifies the number of Wardens currently assigned to this territory.';
        }
        field(31; ActiveMissions; Integer)
        {
            Caption = 'Active Missions';
            Editable = false;
            ToolTip = 'Specifies the number of active missions in this territory.';
            FieldClass = FlowField;
            CalcFormula = count("Warden Mission" where("Territory Code" = field("Code"), "Mission Status" = filter(Planned | Briefed | InProgress)));
        }
        field(40; SeasonalAvailability; Text[100])
        {
            Caption = 'Seasonal Availability';
            ToolTip = 'Specifies seasonal creature availability patterns for this territory.';
        }
        field(50; RiskLevel; Option)
        {
            Caption = 'Risk Level';
            OptionMembers = " ",Low,Medium,High,Extreme;
            OptionCaption = ' ,Low,Medium,High,Extreme';
            ToolTip = 'Specifies the operational risk level for this territory.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(RegionKey; "Region Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Name, "Region Code")
        {
        }
    }
}
