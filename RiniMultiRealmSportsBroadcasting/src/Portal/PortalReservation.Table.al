namespace Nubimancy.SportsBroadcasting.Portal;

table 55021 "Portal Reservation"
{
    Caption = 'Portal Reservation';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Reservation No."; Code[20])
        {
            Caption = 'Reservation No.';
            ToolTip = 'Specifies the unique identifier for this portal reservation.';
            ApplicationArea = All;
        }
        field(10; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event this reservation is for.';
            ApplicationArea = All;
        }
        field(11; "Tournament Code"; Code[20])
        {
            Caption = 'Tournament Code';
            ToolTip = 'Specifies the tournament code.';
            ApplicationArea = All;
        }
        field(20; "Portal Service Code"; Code[20])
        {
            Caption = 'Portal Service Code';
            ToolTip = 'Specifies the portal mage service.';
            ApplicationArea = All;
            TableRelation = "Portal Mage Service"."Service Code";
        }
        field(21; "Backup Service Code"; Code[20])
        {
            Caption = 'Backup Service Code';
            ToolTip = 'Specifies the backup portal mage service.';
            ApplicationArea = All;
            TableRelation = "Portal Mage Service"."Service Code";
        }
        field(30; "Reservation Date"; Date)
        {
            Caption = 'Reservation Date';
            ToolTip = 'Specifies the date for this portal reservation.';
            ApplicationArea = All;
        }
        field(31; "Departure Time"; Time)
        {
            Caption = 'Departure Time';
            ToolTip = 'Specifies the departure time.';
            ApplicationArea = All;
        }
        field(32; "Return Time"; Time)
        {
            Caption = 'Return Time';
            ToolTip = 'Specifies the return time.';
            ApplicationArea = All;
        }
        field(40; "Attendee Type"; Enum "Attendee Type")
        {
            Caption = 'Attendee Type';
            ToolTip = 'Specifies the type of attendees for this reservation.';
            ApplicationArea = All;
        }
        field(41; "Reserved Capacity"; Integer)
        {
            Caption = 'Reserved Capacity';
            ToolTip = 'Specifies the number of spots reserved.';
            ApplicationArea = All;
        }
        field(42; "Confirmed Attendees"; Integer)
        {
            Caption = 'Confirmed Attendees';
            ToolTip = 'Specifies the number of confirmed attendees.';
            ApplicationArea = All;
        }
        field(50; "Total Cost"; Decimal)
        {
            Caption = 'Total Cost';
            ToolTip = 'Specifies the total cost for this reservation.';
            ApplicationArea = All;
        }
        field(51; "Cost Allocated"; Boolean)
        {
            Caption = 'Cost Allocated';
            ToolTip = 'Specifies whether the cost has been allocated.';
            ApplicationArea = All;
        }
        field(60; Status; Enum "Reservation Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the status of this reservation.';
            ApplicationArea = All;
        }
        field(61; "Backup Activated"; Boolean)
        {
            Caption = 'Backup Activated';
            ToolTip = 'Specifies whether the backup portal service was activated.';
            ApplicationArea = All;
        }
        field(70; "Created Date Time"; DateTime)
        {
            Caption = 'Created Date Time';
            ToolTip = 'Specifies when this reservation was created.';
            ApplicationArea = All;
            Editable = false;
        }
        field(71; "Created By"; Code[50])
        {
            Caption = 'Created By';
            ToolTip = 'Specifies the user who created this reservation.';
            ApplicationArea = All;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Reservation No.")
        {
            Clustered = true;
        }
        key(EventKey; "Event No.", "Reservation Date")
        {
        }
        key(ServiceKey; "Portal Service Code", "Reservation Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Reservation No.", "Event No.", "Attendee Type", Status)
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date Time" := CurrentDateTime();
        "Created By" := CopyStr(UserId(), 1, MaxStrLen("Created By"));
        Status := Status::Draft;
    end;
}
