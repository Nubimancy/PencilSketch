namespace Nubimancy.SportsBroadcasting.Portal;

using Nubimancy.SportsBroadcasting.Enums;
using Nubimancy.Exhibition.Event;

table 55003 "Portal Reservation"
{
    Caption = 'Portal Reservation';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this portal reservation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event requiring portal transport.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(3; "Portal Mage Code"; Code[20])
        {
            Caption = 'Portal Mage Code';
            ToolTip = 'Specifies the portal mage assigned to this reservation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Portal Mage Service".Code;
        }
        field(4; "Contact No."; Code[20])
        {
            Caption = 'Contact No.';
            ToolTip = 'Specifies the contact for the attendee being transported.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(5; "Attendee Name"; Text[100])
        {
            Caption = 'Attendee Name';
            ToolTip = 'Specifies the name of the attendee.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Attendee Tier"; Enum "Attendee Tier")
        {
            Caption = 'Attendee Tier';
            ToolTip = 'Specifies the attendee tier for portal access priority.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Reservation Status"; Enum "Portal Reservation Status")
        {
            Caption = 'Reservation Status';
            ToolTip = 'Specifies the current status of this portal reservation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; "Transport Date"; Date)
        {
            Caption = 'Transport Date';
            ToolTip = 'Specifies the date of portal transport.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Transport Time"; Time)
        {
            Caption = 'Transport Time';
            ToolTip = 'Specifies the scheduled time of portal transport.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; "Origin City Code"; Code[20])
        {
            Caption = 'Origin City Code';
            ToolTip = 'Specifies the city of origin for portal transport.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Destination City Code"; Code[20])
        {
            Caption = 'Destination City Code';
            ToolTip = 'Specifies the destination city for portal transport (typically The Peak).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(40; "Estimated Cost"; Decimal)
        {
            Caption = 'Estimated Cost';
            ToolTip = 'Specifies the estimated cost of this portal transport.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(41; "Actual Cost"; Decimal)
        {
            Caption = 'Actual Cost';
            ToolTip = 'Specifies the actual cost incurred for this portal transport.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(50; "Waitlist Position"; Integer)
        {
            Caption = 'Waitlist Position';
            ToolTip = 'Specifies the position on the waitlist if not yet confirmed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(51; "Is Backup"; Boolean)
        {
            Caption = 'Is Backup';
            ToolTip = 'Specifies whether this is a backup portal reservation for contingencies.';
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
        key(EventKey; "Event No.", "Attendee Tier", "Reservation Status")
        {
        }
        key(MageKey; "Portal Mage Code", "Transport Date")
        {
        }
        key(WaitlistKey; "Event No.", "Waitlist Position")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Attendee Name", "Attendee Tier", "Reservation Status")
        {
        }
    }
}
