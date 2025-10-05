namespace Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Country Trade Specialization - tracks import/export specializations per city/country
/// </summary>
table 80006 CountryTradeSpecialization
{
    Caption = 'Country Trade Specialization';
    DataClassification = CustomerContent;

    fields
    {
        field(1; CityCode; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
            NotBlank = true;
        }
        field(2; LineNo; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(10; SpecializationType; Option)
        {
            Caption = 'Specialization Type';
            DataClassification = CustomerContent;
            OptionMembers = Export,Import;
            OptionCaption = 'Export,Import';
        }
        field(11; ItemCategory; Text[100])
        {
            Caption = 'Item Category';
            DataClassification = CustomerContent;
        }
        field(12; Description; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(20; VolumeRating; Integer)
        {
            Caption = 'Volume Rating';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(21; QualityRating; Integer)
        {
            Caption = 'Quality Rating';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(22; SeasonalAvailability; Boolean)
        {
            Caption = 'Seasonal Availability';
            DataClassification = CustomerContent;
        }
        field(100; Active; Boolean)
        {
            Caption = 'Active';
            DataClassification = CustomerContent;
            InitValue = true;
        }
    }

    keys
    {
        key(PK; CityCode, LineNo)
        {
            Clustered = true;
        }
        key(Type; SpecializationType, ItemCategory)
        {
        }
    }
}
