namespace Nubimancy.PortalShop.Transfer;

using Nubimancy.PortalShop.Gateway;

table 61003 "Portal Transfer Order"
{
    Caption = 'Portal Transfer Order';
    DataClassification = CustomerContent;
    LookupPageId = "Portal Transfer List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the unique number for this portal transfer order.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; "Origin Location Code"; Code[10])
        {
            Caption = 'Origin Location Code';
            ToolTip = 'Specifies the location where the item is being transferred from.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(3; "Destination Location Code"; Code[10])
        {
            Caption = 'Destination Location Code';
            ToolTip = 'Specifies the location where the item is being transferred to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item being transferred.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Item;
        }
        field(5; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            ToolTip = 'Specifies the variant of the item being transferred.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity to transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(7; "Status"; Enum "Portal Transfer Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the transfer order.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; "Origin Gateway Code"; Code[20])
        {
            Caption = 'Origin Gateway Code';
            ToolTip = 'Specifies the portal gateway at the origin location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Portal Gateway";
        }
        field(9; "Destination Gateway Code"; Code[20])
        {
            Caption = 'Destination Gateway Code';
            ToolTip = 'Specifies the portal gateway at the destination location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Portal Gateway";
        }
        field(10; "Requested Date"; Date)
        {
            Caption = 'Requested Date';
            ToolTip = 'Specifies the date the transfer was requested.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Scheduled Date"; Date)
        {
            Caption = 'Scheduled Date';
            ToolTip = 'Specifies the date the transfer is scheduled.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Scheduled Time"; Time)
        {
            Caption = 'Scheduled Time';
            ToolTip = 'Specifies the time the transfer is scheduled.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; "Completed Date"; Date)
        {
            Caption = 'Completed Date';
            ToolTip = 'Specifies the date the transfer was completed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(14; "Transfer Cost"; Decimal)
        {
            Caption = 'Transfer Cost';
            ToolTip = 'Specifies the calculated cost for this portal transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(15; "Is Emergency"; Boolean)
        {
            Caption = 'Is Emergency';
            ToolTip = 'Specifies whether this is an emergency transfer with premium cost.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(16; "Is Multi-Leg"; Boolean)
        {
            Caption = 'Is Multi-Leg';
            ToolTip = 'Specifies whether this transfer requires multiple gateway hops.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(17; "Parent Transfer No."; Code[20])
        {
            Caption = 'Parent Transfer No.';
            ToolTip = 'Specifies the parent transfer order for multi-leg transfers.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Portal Transfer Order";
        }
        field(18; "Leg No."; Integer)
        {
            Caption = 'Leg No.';
            ToolTip = 'Specifies the leg number in a multi-leg transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(19; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            ToolTip = 'Specifies the customer associated with this transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer;
        }
        field(20; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            ToolTip = 'Specifies the reason for this transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Description"; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description for this transfer order.';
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
        key(Status; "Status", "Scheduled Date")
        {
        }
        key(Origin; "Origin Location Code", "Status")
        {
        }
        key(Destination; "Destination Location Code", "Status")
        {
        }
    }
}
