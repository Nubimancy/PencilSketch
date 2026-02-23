namespace Nubimancy.PortalShop.Contracts;

using Nubimancy.PortalShop.Gateway;

table 61011 PortalMaintenanceContract
{
    Caption = 'Portal Maintenance Contract';
    DataClassification = CustomerContent;
    LookupPageId = "Portal Maintenance Contract List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the unique contract number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; PortalOwnerType; Enum PortalOwnerType)
        {
            Caption = 'Portal Owner Type';
            ToolTip = 'Specifies the type of entity that owns the portal covered by this contract.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; PortalOwnerCode; Code[20])
        {
            Caption = 'Portal Owner Code';
            ToolTip = 'Specifies the code identifying the portal owner (hero code, guild code, or customer no.).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; PortalLocationCode; Code[10])
        {
            Caption = 'Portal Location Code';
            ToolTip = 'Specifies the location where the portal being maintained is installed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(5; GatewayCode; Code[20])
        {
            Caption = 'Gateway Code';
            ToolTip = 'Specifies the portal gateway covered by this maintenance contract.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Portal Gateway";
        }
        field(6; ContractType; Option)
        {
            Caption = 'Contract Type';
            ToolTip = 'Specifies the level of maintenance contract (Basic, Standard, Premium, Full-Service).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = Basic,Standard,Premium,FullService;
            OptionCaption = 'Basic,Standard,Premium,Full Service';
        }
        field(7; ServiceLevel; Option)
        {
            Caption = 'Service Level';
            ToolTip = 'Specifies the service level agreement (response time tier) for this contract.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = Standard,Priority,Emergency;
            OptionCaption = 'Standard,Priority,Emergency';
        }
        field(8; StartDate; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the date this maintenance contract begins.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; RenewalDate; Date)
        {
            Caption = 'Renewal Date';
            ToolTip = 'Specifies the date this contract is due for renewal.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; MonthlyFee; Decimal)
        {
            Caption = 'Monthly Fee';
            ToolTip = 'Specifies the monthly fee charged for this maintenance contract.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(11; "Status"; Option)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this contract.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = Active,Suspended,Expired,Cancelled;
            OptionCaption = 'Active,Suspended,Expired,Cancelled';
        }
        field(12; ContactName; Text[100])
        {
            Caption = 'Contact Name';
            ToolTip = 'Specifies the primary contact name for the portal owner under this contract.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; "Notes"; Text[500])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes or special terms for this maintenance contract.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(OwnerType; PortalOwnerType, PortalOwnerCode)
        {
        }
        key(Location; PortalLocationCode, "Status")
        {
        }
        key(Renewal; RenewalDate, "Status")
        {
        }
    }
}
