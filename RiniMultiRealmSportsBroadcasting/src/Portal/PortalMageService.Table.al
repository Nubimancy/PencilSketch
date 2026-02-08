namespace Nubimancy.SportsBroadcasting.Portal;

using Nubimancy.Core.Geography;

table 55020 PortalMageService
{
    Caption = 'Portal Mage Service';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ServiceCode; Code[20])
        {
            Caption = 'Service Code';
            ToolTip = 'Specifies the unique identifier for this portal mage service.';
            ApplicationArea = All;
        }
        field(10; MageName; Text[100])
        {
            Caption = 'Mage Name';
            ToolTip = 'Specifies the name of the portal mage.';
            ApplicationArea = All;
        }
        field(11; ServiceProvider; Text[100])
        {
            Caption = 'Service Provider';
            ToolTip = 'Specifies the portal service provider (e.g., Delyra Portal Travel Services).';
            ApplicationArea = All;
        }
        field(20; BaseCityCode; Code[20])
        {
            Caption = 'Base City Code';
            ToolTip = 'Specifies the city where this portal mage is based.';
            ApplicationArea = All;
            TableRelation = City."City Code";
        }
        field(21; "Specialization"; Enum "Portal Specialization")
        {
            Caption = 'Specialization';
            ToolTip = 'Specifies the portal mage specialization.';
            ApplicationArea = All;
        }
        field(30; MaxCapacityperPortal; Integer)
        {
            Caption = 'Max Capacity per Portal';
            ToolTip = 'Specifies the maximum number of people per portal opening.';
            ApplicationArea = All;
        }
        field(31; DailyPortalLimit; Integer)
        {
            Caption = 'Daily Portal Limit';
            ToolTip = 'Specifies the maximum number of portals this mage can open per day.';
            ApplicationArea = All;
        }
        field(32; AvailableCapacity; Integer)
        {
            Caption = 'Available Capacity';
            ToolTip = 'Specifies the remaining capacity available for bookings.';
            ApplicationArea = All;
            Editable = false;
        }
        field(40; CostperPerson; Decimal)
        {
            Caption = 'Cost per Person';
            ToolTip = 'Specifies the cost per person for portal transport.';
            ApplicationArea = All;
        }
        field(41; MinimumBookingFee; Decimal)
        {
            Caption = 'Minimum Booking Fee';
            ToolTip = 'Specifies the minimum fee for portal service.';
            ApplicationArea = All;
        }
        field(50; ReliabilityRating; Decimal)
        {
            Caption = 'Reliability Rating';
            ToolTip = 'Specifies the reliability rating (0-100%).';
            ApplicationArea = All;
        }
        field(51; Status; Enum "Service Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this portal service.';
            ApplicationArea = All;
        }
        field(60; PeakChampionshipApproved; Boolean)
        {
            Caption = 'Peak Championship Approved';
            ToolTip = 'Specifies whether this mage is approved for Peak championship transport.';
            ApplicationArea = All;
        }
        field(61; BackupMageAvailable; Boolean)
        {
            Caption = 'Backup Mage Available';
            ToolTip = 'Specifies whether a backup mage is available.';
            ApplicationArea = All;
        }
    }

    keys
    {
        key(PK; "Service Code")
        {
            Clustered = true;
        }
        key(CityKey; "Base City Code", Status)
        {
        }
        key(CapacityKey; "Available Capacity")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Service Code", "Mage Name", "Service Provider", Status)
        {
        }
    }
}
