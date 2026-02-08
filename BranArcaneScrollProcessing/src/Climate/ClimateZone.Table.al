namespace Nubimancy.ArcaneScroll.Climate;

table 51000 ClimateZone
{
    Caption = 'Climate Zone';
    DataClassification = CustomerContent;
    LookupPageId = ClimateZoneSetup;
    DrillDownPageId = ClimateZoneSetup;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the climate zone.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the climate zone.';
            DataClassification = CustomerContent;
        }
        field(3; ClimateType; Enum "Arcane Climate Zone Type")
        {
            Caption = 'Climate Type';
            ToolTip = 'Specifies the climate classification for this zone.';
            DataClassification = CustomerContent;
        }
        field(4; BaseTemperatureMin; Decimal)
        {
            Caption = 'Base Temperature Min';
            ToolTip = 'Specifies the minimum base temperature for this climate zone.';
            DataClassification = CustomerContent;
        }
        field(5; BaseTemperatureMax; Decimal)
        {
            Caption = 'Base Temperature Max';
            ToolTip = 'Specifies the maximum base temperature for this climate zone.';
            DataClassification = CustomerContent;
        }
        field(6; HumidityLevel; Decimal)
        {
            Caption = 'Humidity Level';
            ToolTip = 'Specifies the average humidity level percentage for this climate zone.';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        field(7; MagicalInterference; Decimal)
        {
            Caption = 'Magical Interference';
            ToolTip = 'Specifies the magical interference level that affects preservation spells in this climate zone.';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        field(8; DefaultPreservationType; Enum "Preservation Type")
        {
            Caption = 'Default Preservation Type';
            ToolTip = 'Specifies the default preservation type recommended for this climate zone.';
            DataClassification = CustomerContent;
        }
        field(9; DegradationRateModifier; Decimal)
        {
            Caption = 'Degradation Rate Modifier';
            ToolTip = 'Specifies the modifier applied to preservation degradation rates in this climate zone. Values above 1.0 indicate accelerated degradation.';
            DataClassification = CustomerContent;
            InitValue = 1;
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(ClimateType; ClimateType) { }
    }
}
