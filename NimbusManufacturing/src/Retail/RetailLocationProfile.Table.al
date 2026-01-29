namespace Nubimancy.Manufacturing.Retail;

table 83060 "Retail Location Profile"
{
    Caption = 'Retail Location Profile';
    DataClassification = CustomerContent;
    LookupPageId = "Retail Location List";
    DrillDownPageId = "Retail Location List";

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location code that this retail profile is associated with.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            NotBlank = true;
        }
        field(2; "Profile Name"; Text[100])
        {
            Caption = 'Profile Name';
            ToolTip = 'Specifies the name of this retail location profile.';
            DataClassification = CustomerContent;
        }
        field(10; "Demand Pattern"; Option)
        {
            Caption = 'Demand Pattern';
            ToolTip = 'Specifies the typical demand pattern for this retail location.';
            DataClassification = CustomerContent;
            OptionMembers = Low,Medium,High,Seasonal;
            OptionCaption = 'Low,Medium,High,Seasonal';
        }
        field(11; "Reorder Point"; Integer)
        {
            Caption = 'Reorder Point';
            ToolTip = 'Specifies the inventory level at which a reorder should be triggered for this location.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(12; "Safety Stock"; Integer)
        {
            Caption = 'Safety Stock';
            ToolTip = 'Specifies the minimum safety stock level to maintain at this location.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(20; "Display Capacity"; Integer)
        {
            Caption = 'Display Capacity';
            ToolTip = 'Specifies the maximum number of items that can be displayed at this retail location.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(21; "Foot Traffic Rating"; Decimal)
        {
            Caption = 'Foot Traffic Rating';
            ToolTip = 'Specifies the average foot traffic rating for this retail location.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(30; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city code where this retail location is situated.';
            DataClassification = CustomerContent;
        }
        field(40; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether this retail location profile is active.';
            DataClassification = CustomerContent;
            InitValue = true;
        }
    }

    keys
    {
        key(PK; "Location Code")
        {
            Clustered = true;
        }
        key(CityKey; "City Code")
        {
        }
        key(DemandKey; "Demand Pattern")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Location Code", "Profile Name", "Demand Pattern")
        {
        }
    }
}
