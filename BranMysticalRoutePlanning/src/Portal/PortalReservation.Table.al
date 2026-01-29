namespace Nubimancy.MysticalRoute.Portal;

using Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Scheduled portal usage reservations.
/// Manages portal bookings with capacity and scheduling.
/// </summary>
table 50003 "Portal Reservation"
{
    Caption = 'Portal Reservation';
    DataClassification = CustomerContent;
    LookupPageId = "Portal Reservation List";
    DrillDownPageId = "Portal Reservation List";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this portal reservation.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(10; "Portal Service Code"; Code[20])
        {
            Caption = 'Portal Service Code';
            ToolTip = 'Specifies the portal service for this reservation.';
            DataClassification = CustomerContent;
            TableRelation = "Portal Service".Code;
        }
        field(11; "Portal Service Description"; Text[100])
        {
            Caption = 'Portal Service Description';
            ToolTip = 'Specifies the description of the portal service.';
            FieldClass = FlowField;
            CalcFormula = lookup("Portal Service".Description where(Code = field("Portal Service Code")));
            Editable = false;
        }
        field(20; "Reservation Date"; Date)
        {
            Caption = 'Reservation Date';
            ToolTip = 'Specifies the date of the portal reservation.';
            DataClassification = CustomerContent;
        }
        field(21; "Reservation Time"; Time)
        {
            Caption = 'Reservation Time';
            ToolTip = 'Specifies the time slot for the portal reservation.';
            DataClassification = CustomerContent;
        }
        field(30; Status; Enum "Reservation Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this reservation.';
            DataClassification = CustomerContent;
        }
        field(40; "Transfer Order No."; Code[20])
        {
            Caption = 'Transfer Order No.';
            ToolTip = 'Specifies the transfer order associated with this reservation.';
            DataClassification = CustomerContent;
        }
        field(41; "Route Code"; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the route this reservation supports.';
            DataClassification = CustomerContent;
        }
        field(50; "Shipment Weight (kg)"; Decimal)
        {
            Caption = 'Shipment Weight (kg)';
            ToolTip = 'Specifies the total weight of the shipment in kilograms.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(51; "Shipment Volume (cbm)"; Decimal)
        {
            Caption = 'Shipment Volume (cbm)';
            ToolTip = 'Specifies the total volume of the shipment in cubic meters.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(60; "Estimated Cost"; Decimal)
        {
            Caption = 'Estimated Cost';
            ToolTip = 'Specifies the estimated cost for this portal reservation.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(70; "Confirmation No."; Code[20])
        {
            Caption = 'Confirmation No.';
            ToolTip = 'Specifies the portal provider confirmation number.';
            DataClassification = CustomerContent;
        }
        field(80; "Created DateTime"; DateTime)
        {
            Caption = 'Created DateTime';
            ToolTip = 'Specifies when this reservation was created.';
            DataClassification = CustomerContent;
        }
        field(81; "Confirmed DateTime"; DateTime)
        {
            Caption = 'Confirmed DateTime';
            ToolTip = 'Specifies when this reservation was confirmed.';
            DataClassification = CustomerContent;
        }
        field(82; "Cancelled DateTime"; DateTime)
        {
            Caption = 'Cancelled DateTime';
            ToolTip = 'Specifies when this reservation was cancelled.';
            DataClassification = CustomerContent;
        }
        field(90; "Cancellation Reason"; Text[250])
        {
            Caption = 'Cancellation Reason';
            ToolTip = 'Specifies the reason for cancellation if applicable.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(PortalDateKey; "Portal Service Code", "Reservation Date")
        {
        }
        key(TransferKey; "Transfer Order No.")
        {
        }
        key(StatusKey; Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Portal Service Code", "Reservation Date", Status)
        {
        }
    }
}
