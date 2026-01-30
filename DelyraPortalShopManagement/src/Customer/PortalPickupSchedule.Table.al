namespace Nubimancy.PortalShop.Customer;

using Nubimancy.PortalShop.Gateway;

table 61004 "Portal Pickup Schedule"
{
    Caption = 'Portal Pickup Schedule';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this pickup schedule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            ToolTip = 'Specifies the customer for this pickup appointment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer;
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location for pickup.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(4; "Pickup Date"; Date)
        {
            Caption = 'Pickup Date';
            ToolTip = 'Specifies the scheduled pickup date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; "Pickup Time"; Time)
        {
            Caption = 'Pickup Time';
            ToolTip = 'Specifies the scheduled pickup time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; "Status"; Enum "Pickup Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the pickup.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; "Transfer Order No."; Code[20])
        {
            Caption = 'Transfer Order No.';
            ToolTip = 'Specifies the portal transfer order for this pickup.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; "Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
            ToolTip = 'Specifies the sales order associated with this pickup.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item for pickup.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Item;
        }
        field(10; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity for pickup.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(11; "Collected Date"; Date)
        {
            Caption = 'Collected Date';
            ToolTip = 'Specifies the date the item was collected.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Notes"; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any notes for this pickup appointment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Customer; "Customer No.", "Pickup Date")
        {
        }
        key(Location; "Location Code", "Pickup Date", "Status")
        {
        }
    }
}
