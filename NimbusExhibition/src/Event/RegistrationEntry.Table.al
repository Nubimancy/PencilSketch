namespace Nubimancy.Exhibition.Event;

table 82012 "Registration Entry"
{
    Caption = 'Registration Entry';
    DataClassification = CustomerContent;
    DataCaptionFields = "Event No.", "Participant Name";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique identifier for the registration entry.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event number this registration belongs to.';
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(3; "Participant Contact No."; Code[20])
        {
            Caption = 'Participant Contact No.';
            ToolTip = 'Specifies the contact number of the participant.';
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(4; "Participant Name"; Text[100])
        {
            Caption = 'Participant Name';
            ToolTip = 'Specifies the name of the participant.';
            DataClassification = CustomerContent;
        }
        field(5; "Registration Status"; Enum RegistrationStatus)
        {
            Caption = 'Registration Status';
            ToolTip = 'Specifies the current status of the registration.';
            DataClassification = CustomerContent;
        }
        field(6; "Registration Date"; Date)
        {
            Caption = 'Registration Date';
            ToolTip = 'Specifies the date when the registration was created.';
            DataClassification = CustomerContent;
        }
        field(7; "Confirmed Date"; Date)
        {
            Caption = 'Confirmed Date';
            ToolTip = 'Specifies the date when the registration was confirmed.';
            DataClassification = CustomerContent;
        }
        field(8; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes for the registration.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Event No.", "Registration Status")
        {
        }
        key(Key3; "Participant Contact No.")
        {
        }
    }
}
