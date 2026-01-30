namespace Nubimancy.PortalShop.Inventory;

using Nubimancy.PortalShop.Gateway;

table 61002 "Cross-Location Reservation"
{
    Caption = 'Cross-Location Reservation';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this reservation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item being reserved.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Item;
        }
        field(3; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            ToolTip = 'Specifies the variant of the item being reserved.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "Source Location Code"; Code[10])
        {
            Caption = 'Source Location Code';
            ToolTip = 'Specifies the location where the item is physically held.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(5; "Destination Location Code"; Code[10])
        {
            Caption = 'Destination Location Code';
            ToolTip = 'Specifies the location where the item will be picked up.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(6; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            ToolTip = 'Specifies the customer for whom this reservation is made.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer;
        }
        field(7; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity reserved.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(8; "Reservation Date"; Date)
        {
            Caption = 'Reservation Date';
            ToolTip = 'Specifies the date the reservation was created.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; "Expiry Date"; Date)
        {
            Caption = 'Expiry Date';
            ToolTip = 'Specifies the date the reservation expires if not fulfilled.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Fulfilled"; Boolean)
        {
            Caption = 'Fulfilled';
            ToolTip = 'Specifies whether this reservation has been fulfilled.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Transfer Order No."; Code[20])
        {
            Caption = 'Transfer Order No.';
            ToolTip = 'Specifies the portal transfer order associated with this reservation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Status"; Enum "Portal Transfer Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the status of the reservation.';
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
        key(Item; "Item No.", "Source Location Code")
        {
        }
        key(Customer; "Customer No.", "Reservation Date")
        {
        }
    }
}
