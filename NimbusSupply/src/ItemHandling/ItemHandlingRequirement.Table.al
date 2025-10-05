namespace Nimbus.Supply.ItemHandling;

/// <summary>
/// Item Handling Requirement - special handling needs for items during storage and transport
/// </summary>
table 81001 ItemHandlingRequirement
{
    Caption = 'Item Handling Requirement';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ItemNo; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item;
            NotBlank = true;
        }
        field(2; LineNo; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(10; RequirementType; Enum HandlingRequirementType)
        {
            Caption = 'Requirement Type';
            DataClassification = CustomerContent;
        }
        field(11; Description; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(20; TemperatureMin; Decimal)
        {
            Caption = 'Min Temperature';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(21; TemperatureMax; Decimal)
        {
            Caption = 'Max Temperature';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(22; TemperatureUnit; Option)
        {
            Caption = 'Temperature Unit';
            DataClassification = CustomerContent;
            OptionMembers = Celsius,Fahrenheit,Magical;
            OptionCaption = 'Celsius,Fahrenheit,Magical';
        }
        field(30; MagicalEnergyLevel; Integer)
        {
            Caption = 'Magical Energy Level';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(31; RequiresEnchantedContainer; Boolean)
        {
            Caption = 'Requires Enchanted Container';
            DataClassification = CustomerContent;
        }
        field(40; MaxTransitTime; Duration)
        {
            Caption = 'Max Transit Time';
            DataClassification = CustomerContent;
        }
        field(41; MaxStorageTime; Duration)
        {
            Caption = 'Max Storage Time';
            DataClassification = CustomerContent;
        }
        field(50; HandlingCostPercentage; Decimal)
        {
            Caption = 'Handling Cost Percentage';
            DataClassification = CustomerContent;
            MinValue = 0;
            DecimalPlaces = 0 : 2;
        }
        field(100; Mandatory; Boolean)
        {
            Caption = 'Mandatory';
            DataClassification = CustomerContent;
            InitValue = true;
        }
    }

    keys
    {
        key(PK; ItemNo, LineNo)
        {
            Clustered = true;
        }
        key(Type; RequirementType, Mandatory)
        {
        }
    }
}
