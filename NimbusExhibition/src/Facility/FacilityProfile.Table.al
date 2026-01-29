namespace Nubimancy.Exhibition.Facility;

using Nubimancy.CoreFoundation.Geographic;

table 82020 "Facility Profile"
{
    Caption = 'Facility Profile';
    DataClassification = CustomerContent;
    DataCaptionFields = Code, Name;
    LookupPageId = "Facility List";
    DrillDownPageId = "Facility List";

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the facility.';
            DataClassification = CustomerContent;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the name of the facility.';
            DataClassification = CustomerContent;
        }
        field(3; "Facility Type"; Enum FacilityType)
        {
            Caption = 'Facility Type';
            ToolTip = 'Specifies the type of facility (Arena, Preserve, Workshop, Classroom, Venue).';
            DataClassification = CustomerContent;
        }
        field(4; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city code where the facility is located.';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location code for the facility.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(6; Capacity; Integer)
        {
            Caption = 'Capacity';
            ToolTip = 'Specifies the maximum capacity of the facility.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(7; "Daily Rate"; Decimal)
        {
            Caption = 'Daily Rate';
            ToolTip = 'Specifies the daily rental rate for the facility.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(8; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies additional details about the facility.';
            DataClassification = CustomerContent;
        }
        field(9; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether the facility is currently active and available for booking.';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(10; "Maintenance Schedule"; Text[100])
        {
            Caption = 'Maintenance Schedule';
            ToolTip = 'Specifies the maintenance schedule for the facility.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(Key2; "Facility Type", Active)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Name, "Facility Type")
        {
        }
    }
}
