namespace Nimbus.Exhibition.Facilities;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Facility - arenas, enclosures, classrooms
/// </summary>
table 82020 Facility
{
    Caption = 'Facility';
    DataClassification = CustomerContent;
    LookupPageId = FacilityList;
    DrillDownPageId = FacilityList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Facility Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Facility Name';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(3; FacilityType; Enum FacilityType)
        {
            Caption = 'Facility Type';
            DataClassification = CustomerContent;
        }
        field(10; CityCode; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(11; LocationCode; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(20; Capacity; Integer)
        {
            Caption = 'Capacity';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(21; SpectatorCapacity; Integer)
        {
            Caption = 'Spectator Capacity';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(30; EnvironmentType; Text[50])
        {
            Caption = 'Environment Type';
            DataClassification = CustomerContent;
        }
        field(31; ClimateControlled; Boolean)
        {
            Caption = 'Climate Controlled';
            DataClassification = CustomerContent;
        }
        field(32; MagicalEnhanced; Boolean)
        {
            Caption = 'Magical Enhanced';
            DataClassification = CustomerContent;
        }
        field(40; UniqueCharacteristics; Text[250])
        {
            Caption = 'Unique Characteristics';
            DataClassification = CustomerContent;
        }
        field(41; HazardLevel; Integer)
        {
            Caption = 'Hazard Level';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(50; MaintenanceCost; Decimal)
        {
            Caption = 'Maintenance Cost';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(51; RentalRate; Decimal)
        {
            Caption = 'Rental Rate';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(60; ManagerName; Text[100])
        {
            Caption = 'Manager Name';
            DataClassification = CustomerContent;
        }
        field(61; ContactInformation; Text[100])
        {
            Caption = 'Contact Information';
            DataClassification = CustomerContent;
        }
        field(100; Blocked; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = CustomerContent;
        }
        field(101; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(Type; FacilityType, CityCode)
        {
        }
        key(City; CityCode, Name)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Name, FacilityType, CityCode)
        {
        }
        fieldgroup(Brick; Code, Name, FacilityType)
        {
        }
    }

    trigger OnInsert()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;
}
