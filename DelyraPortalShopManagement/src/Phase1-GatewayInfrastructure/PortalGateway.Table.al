namespace Nubimancy.PortalShop.Gateway;

table 61000 "Portal Gateway"
{
    Caption = 'Portal Gateway';
    DataClassification = CustomerContent;
    LookupPageId = "Portal Network Dashboard";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the portal gateway.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; "Description"; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the portal gateway.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location where this portal gateway is installed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(4; "Status"; Enum "Gateway Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current operational status of the gateway.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; "Max Transfers Per Hour"; Integer)
        {
            Caption = 'Max Transfers Per Hour';
            ToolTip = 'Specifies the maximum number of transfers this gateway can handle per hour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(6; "Current Hour Transfers"; Integer)
        {
            Caption = 'Current Hour Transfers';
            ToolTip = 'Specifies the number of transfers scheduled in the current hour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(7; "Last Maintenance Date"; Date)
        {
            Caption = 'Last Maintenance Date';
            ToolTip = 'Specifies the date of the last maintenance performed on this gateway.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; "Next Maintenance Date"; Date)
        {
            Caption = 'Next Maintenance Date';
            ToolTip = 'Specifies the scheduled date for the next maintenance.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; "Portal Mage Code"; Code[20])
        {
            Caption = 'Portal Mage Code';
            ToolTip = 'Specifies the portal mage assigned to this gateway.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Base Transfer Cost"; Decimal)
        {
            Caption = 'Base Transfer Cost';
            ToolTip = 'Specifies the base cost for a single transfer through this gateway.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(11; "Emergency Cost Multiplier"; Decimal)
        {
            Caption = 'Emergency Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier applied for emergency transfers.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            InitValue = 2;
            MinValue = 1;
        }
        field(12; "Connected Gateway Code"; Code[20])
        {
            Caption = 'Connected Gateway Code';
            ToolTip = 'Specifies the default connected gateway for direct transfers.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Portal Gateway";
        }
        field(13; "Operational Since"; Date)
        {
            Caption = 'Operational Since';
            ToolTip = 'Specifies the date this gateway became operational.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(14; "Total Transfers"; Integer)
        {
            Caption = 'Total Transfers';
            ToolTip = 'Specifies the total number of transfers processed by this gateway.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(Location; "Location Code")
        {
        }
        key(Status; "Status")
        {
        }
    }
}
