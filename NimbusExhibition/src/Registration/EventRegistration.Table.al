namespace Nimbus.Exhibition.Registration;

using Nimbus.Exhibition.Events;
using Nimbus.Exhibition.Participants;

/// <summary>
/// Event Registration - participant registration for events
/// </summary>
table 82040 EventRegistration
{
    Caption = 'Event Registration';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EventNo; Code[20])
        {
            Caption = 'Event No.';
            DataClassification = CustomerContent;
            TableRelation = Event;
            NotBlank = true;
        }
        field(2; ParticipantNo; Code[20])
        {
            Caption = 'Participant No.';
            DataClassification = CustomerContent;
            TableRelation = Participant;
            NotBlank = true;
        }
        field(10; RegistrationDate; Date)
        {
            Caption = 'Registration Date';
            DataClassification = CustomerContent;
        }
        field(11; RegistrationTime; Time)
        {
            Caption = 'Registration Time';
            DataClassification = CustomerContent;
        }
        field(20; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Pending,Confirmed,Waitlist,Cancelled,Attended;
            OptionCaption = 'Pending,Confirmed,Waitlist,Cancelled,Attended';
        }
        field(21; QualificationStatus; Option)
        {
            Caption = 'Qualification Status';
            DataClassification = CustomerContent;
            OptionMembers = " ",Pending,Qualified,NotQualified;
            OptionCaption = ' ,Pending,Qualified,Not Qualified';
        }
        field(30; PaymentStatus; Option)
        {
            Caption = 'Payment Status';
            DataClassification = CustomerContent;
            OptionMembers = " ",Pending,Paid,Refunded,Waived;
            OptionCaption = ' ,Pending,Paid,Refunded,Waived';
        }
        field(31; PaymentAmount; Decimal)
        {
            Caption = 'Payment Amount';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(40; Notes; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }
        field(100; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; EventNo, ParticipantNo)
        {
            Clustered = true;
        }
        key(Participant; ParticipantNo, RegistrationDate)
        {
        }
        key(Status; Status, EventNo)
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
