namespace Nubimancy.CommunityEvent.Event;

using Nubimancy.CommunityEvent.Event;
using Microsoft.Sales.Customer;

table 64020 EventSupplyContract
{
    Caption = 'Event Supply Contract';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ContractNo; Code[20])
        {
            Caption = 'Contract No.';
            ToolTip = 'Specifies the unique identifier for this contract.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; EventName; Text[100])
        {
            Caption = 'Event Name';
            ToolTip = 'Specifies the name of the event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; EventType; Option)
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
        field(10; CustomerNo; Code[20])
        {
            Caption = 'Customer No.';
            ToolTip = 'Specifies the customer for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(11; CustomerName; Text[100])
        {
            Caption = 'Customer Name';
            ToolTip = 'Specifies the customer name.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; EventDate; Date)
        {
            Caption = 'Event Date';
            ToolTip = 'Specifies the date of the event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; EventLocationCode; Code[20])
        {
            Caption = 'Event Location Code';
            ToolTip = 'Specifies the location of the event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(22; EventLocationName; Text[100])
        {
            Caption = 'Event Location Name';
            ToolTip = 'Specifies the name of the event location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(23; ExpectedAttendance; Integer)
        {
            Caption = 'Expected Attendance';
            ToolTip = 'Specifies the expected number of attendees.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; TotalBarrelsContracted; Integer)
        {
            Caption = 'Total Barrels Contracted';
            ToolTip = 'Specifies the total number of barrels contracted.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; TotalBarrelsDelivered; Integer)
        {
            Caption = 'Total Barrels Delivered';
            ToolTip = 'Specifies the total number of barrels delivered.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(32; TotalBarrelsReturned; Integer)
        {
            Caption = 'Total Barrels Returned';
            ToolTip = 'Specifies the total number of barrels returned after the event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(33; BreakageCount; Integer)
        {
            Caption = 'Breakage Count';
            ToolTip = 'Specifies the number of barrels broken or damaged.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(40; StagingRequiredDays; Integer)
        {
            Caption = 'Staging Required Days';
            ToolTip = 'Specifies the number of days before the event for staging.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(41; StagingLocationCode; Code[20])
        {
            Caption = 'Staging Location Code';
            ToolTip = 'Specifies the location for pre-event staging.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(42; StagingDate; Date)
        {
            Caption = 'Staging Date';
            ToolTip = 'Specifies the date when staging should begin.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(50; ContractAmount; Decimal)
        {
            Caption = 'Contract Amount';
            ToolTip = 'Specifies the total contract amount.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(51; ActualRevenue; Decimal)
        {
            Caption = 'Actual Revenue';
            ToolTip = 'Specifies the actual revenue from this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(52; TotalCosts; Decimal)
        {
            Caption = 'Total Costs';
            ToolTip = 'Specifies the total costs for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(53; Profitability; Decimal)
        {
            Caption = 'Profitability';
            ToolTip = 'Specifies the profitability (revenue - costs).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(60; SpecialRequirements; Text[250])
        {
            Caption = 'Special Requirements';
            ToolTip = 'Specifies any special requirements for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(61; ContactPerson; Text[100])
        {
            Caption = 'Contact Person';
            ToolTip = 'Specifies the contact person for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(62; ContactEmail; Text[100])
        {
            Caption = 'Contact Email';
            ToolTip = 'Specifies the contact email.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; ContractNo)
        {
            Clustered = true;
        }
        key(EventDate; EventDate, Status)
        {
        }
        key(Customer; CustomerNo)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ContractNo, EventName, EventType, EventDate)
        {
        }
    }
}
