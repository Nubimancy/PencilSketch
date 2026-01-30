namespace Nubimancy.Tournament.Arena;

using Nubimancy.CoreFoundation.Geographic;

table 53000 "Arena Profile"
{
    Caption = 'Arena Profile';
    DataClassification = CustomerContent;
    LookupPageId = "Arena Profile Card";
    DrillDownPageId = "Arena Profile Card";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the arena.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the name of the arena.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Arena Type"; Enum "Arena Type")
        {
            Caption = 'Arena Type';
            ToolTip = 'Specifies the type of arena environment (Sea, Underground, Volcanic, Desert, Mountain).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city where this arena is located.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(5; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a detailed description of the arena.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; Capacity; Integer)
        {
            Caption = 'Capacity';
            ToolTip = 'Specifies the maximum spectator capacity of the arena.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(11; "Fighter Capacity"; Integer)
        {
            Caption = 'Fighter Capacity';
            ToolTip = 'Specifies the maximum number of fighters the arena can host simultaneously.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(20; "Difficulty Weighting"; Decimal)
        {
            Caption = 'Difficulty Weighting';
            ToolTip = 'Specifies the point multiplier for this arena (e.g., Volcanic=1.5, Sea=1.3, Desert=1.2, Underground=1.1, Mountain=1.0).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
            MinValue = 0;
        }
        field(21; "Environmental Risk %"; Decimal)
        {
            Caption = 'Environmental Risk %';
            ToolTip = 'Specifies the baseline environmental risk percentage for the arena.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(22; "Safety Threshold %"; Decimal)
        {
            Caption = 'Safety Threshold %';
            ToolTip = 'Specifies the maximum environmental severity percentage before matches are delayed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(30; "Cultural Combat Rules"; Text[250])
        {
            Caption = 'Cultural Combat Rules';
            ToolTip = 'Specifies cultural combat rules specific to this arena location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Restricted Techniques"; Text[250])
        {
            Caption = 'Restricted Techniques';
            ToolTip = 'Specifies techniques that are restricted at this arena.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(32; "Required Rituals"; Text[250])
        {
            Caption = 'Required Rituals';
            ToolTip = 'Specifies rituals required before matches at this arena.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(40; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether the arena is currently active and available for tournaments.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(ArenaTypeKey; "Arena Type")
        {
        }
        key(CityKey; "City Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Name, "Arena Type")
        {
        }
        fieldgroup(Brick; "Code", Name, "Arena Type", "Difficulty Weighting")
        {
        }
    }
}
