namespace Nimbus.Exhibition.Events;

using Nimbus.CoreFoundation.Cities.Management;
using Nimbus.Exhibition.Facilities;

/// <summary>
/// Event - tournaments, educational programs, competitions
/// </summary>
table 82010 Event
{
    Caption = 'Event';
    DataClassification = CustomerContent;
    LookupPageId = EventList;
    DrillDownPageId = EventList;

    fields
    {
        field(1; No; Code[20])
        {
            Caption = 'Event No.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Event Name';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(3; EventType; Enum EventType)
        {
            Caption = 'Event Type';
            DataClassification = CustomerContent;
        }
        field(10; Description; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(11; FacilityCode; Code[20])
        {
            Caption = 'Facility Code';
            DataClassification = CustomerContent;
            TableRelation = Facility;
        }
        field(12; CityCode; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(20; StartDate; Date)
        {
            Caption = 'Start Date';
            DataClassification = CustomerContent;
        }
        field(21; EndDate; Date)
        {
            Caption = 'End Date';
            DataClassification = CustomerContent;
        }
        field(22; Duration; Duration)
        {
            Caption = 'Duration';
            DataClassification = CustomerContent;
        }
        field(30; MaxParticipants; Integer)
        {
            Caption = 'Max Participants';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(31; RegisteredParticipants; Integer)
        {
            Caption = 'Registered Participants';
            FieldClass = FlowField;
            CalcFormula = count(EventRegistration where(EventNo = field(No), Status = const(Confirmed)));
            Editable = false;
        }
        field(40; RegistrationOpenDate; Date)
        {
            Caption = 'Registration Open Date';
            DataClassification = CustomerContent;
        }
        field(41; RegistrationCloseDate; Date)
        {
            Caption = 'Registration Close Date';
            DataClassification = CustomerContent;
        }
        field(50; DifficultyLevel; Integer)
        {
            Caption = 'Difficulty Level';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(51; MinimumAge; Integer)
        {
            Caption = 'Minimum Age';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(52; RequiresQualification; Boolean)
        {
            Caption = 'Requires Qualification';
            DataClassification = CustomerContent;
        }
        field(60; EntryFee; Decimal)
        {
            Caption = 'Entry Fee';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(61; PrizePool; Decimal)
        {
            Caption = 'Prize Pool';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(70; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Planned,Open,InProgress,Completed,Cancelled;
            OptionCaption = 'Planned,Open,In Progress,Completed,Cancelled';
        }
        field(100; Blocked; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = CustomerContent;
        }
        field(101; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; No)
        {
            Clustered = true;
        }
        key(Type; EventType, StartDate)
        {
        }
        key(Facility; FacilityCode, StartDate)
        {
        }
        key(Status; Status, StartDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; No, Name, EventType, StartDate)
        {
        }
        fieldgroup(Brick; No, Name, Status)
        {
        }
    }

    trigger OnInsert()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;
}
