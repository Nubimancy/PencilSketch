namespace Nimbus.Exhibition.Scheduling;

using Nimbus.Exhibition.Facilities;
using Nimbus.Exhibition.Events;

/// <summary>
/// Facility Schedule - booking and scheduling for facilities
/// </summary>
table 82050 FacilitySchedule
{
    Caption = 'Facility Schedule';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(10; FacilityCode; Code[20])
        {
            Caption = 'Facility Code';
            DataClassification = CustomerContent;
            TableRelation = Facility;
            NotBlank = true;
        }
        field(11; EventNo; Code[20])
        {
            Caption = 'Event No.';
            DataClassification = CustomerContent;
            TableRelation = Event;
        }
        field(20; StartDateTime; DateTime)
        {
            Caption = 'Start Date Time';
            DataClassification = CustomerContent;
        }
        field(21; EndDateTime; DateTime)
        {
            Caption = 'End Date Time';
            DataClassification = CustomerContent;
        }
        field(22; Duration; Duration)
        {
            Caption = 'Duration';
            DataClassification = CustomerContent;
        }
        field(30; BookingType; Option)
        {
            Caption = 'Booking Type';
            DataClassification = CustomerContent;
            OptionMembers = Event,Maintenance,Private,Rehearsal,Setup;
            OptionCaption = 'Event,Maintenance,Private,Rehearsal,Setup';
        }
        field(31; BookedBy; Text[100])
        {
            Caption = 'Booked By';
            DataClassification = CustomerContent;
        }
        field(40; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Tentative,Confirmed,InProgress,Completed,Cancelled;
            OptionCaption = 'Tentative,Confirmed,In Progress,Completed,Cancelled';
        }
        field(50; Notes; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(Facility; FacilityCode, StartDateTime)
        {
        }
        key(Event; EventNo, StartDateTime)
        {
        }
    }
}
