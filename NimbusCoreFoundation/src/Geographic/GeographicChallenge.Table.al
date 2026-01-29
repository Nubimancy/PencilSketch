namespace Nubimancy.CoreFoundation.Geographic;

table 80051 "Geographic Challenge"
{
    Caption = 'Geographic Challenge';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(10; "City Code"; Code[20])
        {
            Caption = 'City Code';
            TableRelation = City.Code;
            ToolTip = 'Specifies the city where this geographic challenge exists.';
        }
        field(11; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code;
            ToolTip = 'Specifies the specific location affected by this challenge.';
        }
        field(20; "Challenge Type"; Enum "Geographic Challenge Type")
        {
            Caption = 'Challenge Type';
            ToolTip = 'Specifies the type of geographic difficulty.';
        }
        field(30; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this geographic challenge and its impact on operations.';
        }
        field(40; "Difficulty Rating"; Integer)
        {
            Caption = 'Difficulty Rating';
            MinValue = 1;
            MaxValue = 10;
            ToolTip = 'Specifies the difficulty rating (1=minor, 10=extreme) for route planning and logistics.';
        }
        field(50; "Seasonal Variation"; Boolean)
        {
            Caption = 'Seasonal Variation';
            ToolTip = 'Specifies whether this challenge varies by season (e.g., frozen passes in winter).';
        }
        field(60; "Mitigation Notes"; Text[250])
        {
            Caption = 'Mitigation Notes';
            ToolTip = 'Specifies known mitigation strategies for this geographic challenge.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(CityKey; "City Code")
        {
        }
        key(TypeKey; "Challenge Type")
        {
        }
    }
}
