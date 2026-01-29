namespace Nubimancy.Exhibition.Event;

using Nubimancy.CoreFoundation.Geographic;

table 82010 "Event Header"
{
    Caption = 'Event Header';
    DataClassification = CustomerContent;
    DataCaptionFields = "No.", Description;
    LookupPageId = "Event List";
    DrillDownPageId = "Event List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the unique identifier for the event.';
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the event.';
            DataClassification = CustomerContent;
        }
        field(3; "Event Status"; Enum EventStatus)
        {
            Caption = 'Event Status';
            ToolTip = 'Specifies the current status of the event.';
            DataClassification = CustomerContent;
        }
        field(4; "Event Type"; Option)
        {
            Caption = 'Event Type';
            ToolTip = 'Specifies the type of event.';
            DataClassification = CustomerContent;
            OptionMembers = " ",Tournament,Exhibition,Educational,Conservation,Auction;
            OptionCaption = ' ,Tournament,Exhibition,Educational,Conservation,Auction';
        }
        field(5; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city where the event takes place.';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(6; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location code for the event.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(7; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the start date of the event.';
            DataClassification = CustomerContent;
        }
        field(8; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the end date of the event.';
            DataClassification = CustomerContent;
        }
        field(9; Capacity; Integer)
        {
            Caption = 'Capacity';
            ToolTip = 'Specifies the maximum number of participants for the event.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(10; "Current Registrations"; Integer)
        {
            Caption = 'Current Registrations';
            ToolTip = 'Specifies the current number of confirmed registrations for the event.';
            FieldClass = FlowField;
            CalcFormula = count("Registration Entry" where("Event No." = field("No."), "Registration Status" = const(Confirmed)));
            Editable = false;
        }
        field(11; "Organizer Contact No."; Code[20])
        {
            Caption = 'Organizer Contact No.';
            ToolTip = 'Specifies the contact number of the event organizer.';
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(12; "Description 2"; Text[250])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies additional description for the event.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Event Status", "Start Date")
        {
        }
        key(Key3; "Event Type", "Start Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Description, "Event Status")
        {
        }
    }
}
