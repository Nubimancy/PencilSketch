namespace Nubimancy.CommunityEvent.Event;

using Nubimancy.CommunityEvent.Event;
using Microsoft.Sales.Customer;

table 64020 "Event Supply Contract"
{
    Caption = 'Event Supply Contract';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Contract No."; Code[20])
        {
            Caption = 'Contract No.';
            ToolTip = 'Specifies the unique identifier for this contract.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; "Event Name"; Text[100])
        {
            Caption = 'Event Name';
            ToolTip = 'Specifies the name of the event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Event Type"; Option)
        {
            Caption = 'Event Type';
            ToolTip = 'Specifies the type of event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Tournament","Festival","Celebration","Corporate","Diplomatic","Other";
            OptionCaption = ' ,Tournament,Festival,Celebration,Corporate,Diplomatic,Other';
        }
        field(4; Status; Enum EventSupplyStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the contract.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            ToolTip = 'Specifies the customer for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(11; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            ToolTip = 'Specifies the customer name.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; "Event Date"; Date)
        {
            Caption = 'Event Date';
            ToolTip = 'Specifies the date of the event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Event Location Code"; Code[20])
        {
            Caption = 'Event Location Code';
            ToolTip = 'Specifies the location of the event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(22; "Event Location Name"; Text[100])
        {
            Caption = 'Event Location Name';
            ToolTip = 'Specifies the name of the event location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(23; "Expected Attendance"; Integer)
        {
            Caption = 'Expected Attendance';
            ToolTip = 'Specifies the expected number of attendees.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; "Total Barrels Contracted"; Integer)
        {
            Caption = 'Total Barrels Contracted';
            ToolTip = 'Specifies the total number of barrels contracted.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Total Barrels Delivered"; Integer)
        {
            Caption = 'Total Barrels Delivered';
            ToolTip = 'Specifies the total number of barrels delivered.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(32; "Total Barrels Returned"; Integer)
        {
            Caption = 'Total Barrels Returned';
            ToolTip = 'Specifies the total number of barrels returned after the event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(33; "Breakage Count"; Integer)
        {
            Caption = 'Breakage Count';
            ToolTip = 'Specifies the number of barrels broken or damaged.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(40; "Staging Required Days"; Integer)
        {
            Caption = 'Staging Required Days';
            ToolTip = 'Specifies the number of days before the event for staging.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(41; "Staging Location Code"; Code[20])
        {
            Caption = 'Staging Location Code';
            ToolTip = 'Specifies the location for pre-event staging.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(42; "Staging Date"; Date)
        {
            Caption = 'Staging Date';
            ToolTip = 'Specifies the date when staging should begin.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(50; "Contract Amount"; Decimal)
        {
            Caption = 'Contract Amount';
            ToolTip = 'Specifies the total contract amount.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(51; "Actual Revenue"; Decimal)
        {
            Caption = 'Actual Revenue';
            ToolTip = 'Specifies the actual revenue from this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(52; "Total Costs"; Decimal)
        {
            Caption = 'Total Costs';
            ToolTip = 'Specifies the total costs for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(53; "Profitability"; Decimal)
        {
            Caption = 'Profitability';
            ToolTip = 'Specifies the profitability (revenue - costs).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(60; "Special Requirements"; Text[250])
        {
            Caption = 'Special Requirements';
            ToolTip = 'Specifies any special requirements for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(61; "Contact Person"; Text[100])
        {
            Caption = 'Contact Person';
            ToolTip = 'Specifies the contact person for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(62; "Contact Email"; Text[100])
        {
            Caption = 'Contact Email';
            ToolTip = 'Specifies the contact email.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Contract No.")
        {
            Clustered = true;
        }
        key(EventDate; "Event Date", Status)
        {
        }
        key(Customer; "Customer No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Contract No.", "Event Name", "Event Type", "Event Date")
        {
        }
    }
}
