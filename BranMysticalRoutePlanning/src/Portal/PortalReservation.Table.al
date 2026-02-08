namespace Nubimancy.MysticalRoute.Portal;

using Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Scheduled portal usage reservations.
/// Manages portal bookings with capacity and scheduling.
/// </summary>
table 50003 PortalReservation
{
    Caption = 'Portal Reservation';
    DataClassification = CustomerContent;
    LookupPageId = PortalReservationList;
    DrillDownPageId = PortalReservationList;

    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this portal reservation.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(10; PortalServiceCode; Code[20])
        {
            Caption = 'Portal Service Code';
            ToolTip = 'Specifies the portal service for this reservation.';
            DataClassification = CustomerContent;
            TableRelation = "Portal Service".Code;
        }
        field(11; PortalServiceDescription; Text[100])
        {
            Caption = 'Portal Service Description';
            ToolTip = 'Specifies the description of the portal service.';
            FieldClass = FlowField;
            CalcFormula = lookup(PortalService.Description where(Code = field(PortalServiceCode)));
            Editable = false;
        }
        field(20; ReservationDate; Date)
        {
            Caption = 'Reservation Date';
            ToolTip = 'Specifies the date of the portal reservation.';
            DataClassification = CustomerContent;
        }
        field(21; ReservationTime; Time)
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
        field(40; TransferOrderNo; Code[20])
        {
            Caption = 'Transfer Order No.';
            ToolTip = 'Specifies the transfer order associated with this reservation.';
            DataClassification = CustomerContent;
        }
        field(41; RouteCode; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the route this reservation supports.';
            DataClassification = CustomerContent;
        }
        field(50; ShipmentWeight(kg); Decimal)
        {
            Caption = 'Shipment Weight (kg)';
            ToolTip = 'Specifies the total weight of the shipment in kilograms.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(51; ShipmentVolume(cbm); Decimal)
        {
            Caption = 'Shipment Volume (cbm)';
            ToolTip = 'Specifies the total volume of the shipment in cubic meters.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(60; EstimatedCost; Decimal)
        {
            Caption = 'Estimated Cost';
            ToolTip = 'Specifies the estimated cost for this portal reservation.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(70; ConfirmationNo; Code[20])
        {
            Caption = 'Confirmation No.';
            ToolTip = 'Specifies the portal provider confirmation number.';
            DataClassification = CustomerContent;
        }
        field(80; CreatedDateTime; DateTime)
        {
            Caption = 'Created DateTime';
            ToolTip = 'Specifies when this reservation was created.';
            DataClassification = CustomerContent;
        }
        field(81; ConfirmedDateTime; DateTime)
        {
            Caption = 'Confirmed DateTime';
            ToolTip = 'Specifies when this reservation was confirmed.';
            DataClassification = CustomerContent;
        }
        field(82; CancelledDateTime; DateTime)
        {
            Caption = 'Cancelled DateTime';
            ToolTip = 'Specifies when this reservation was cancelled.';
            DataClassification = CustomerContent;
        }
        field(90; CancellationReason; Text[250])
        {
            Caption = 'Cancellation Reason';
            ToolTip = 'Specifies the reason for cancellation if applicable.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(PortalDateKey; PortalServiceCode, ReservationDate)
        {
        }
        key(TransferKey; TransferOrderNo)
        {
        }
        key(StatusKey; Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; EntryNo, PortalServiceCode, ReservationDate, Status)
        {
        }
    }
}
