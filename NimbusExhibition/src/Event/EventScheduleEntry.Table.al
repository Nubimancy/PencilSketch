namespace Nubimancy.Exhibition.Event;

table 82011 "Event Schedule Entry"
{
    Caption = 'Event Schedule Entry';
    DataClassification = CustomerContent;
    DataCaptionFields = "Event No.", Description;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique identifier for the schedule entry.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event number this schedule entry belongs to.';
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(3; "Schedule Date"; Date)
        {
            Caption = 'Schedule Date';
            ToolTip = 'Specifies the date of the scheduled activity.';
            DataClassification = CustomerContent;
        }
        field(4; "Start Time"; Time)
        {
            Caption = 'Start Time';
            ToolTip = 'Specifies the start time of the scheduled activity.';
            DataClassification = CustomerContent;
        }
        field(5; "End Time"; Time)
        {
            Caption = 'End Time';
            ToolTip = 'Specifies the end time of the scheduled activity.';
            DataClassification = CustomerContent;
        }
        field(6; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the scheduled activity.';
            DataClassification = CustomerContent;
        }
        field(7; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location code for the scheduled activity.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(8; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            ToolTip = 'Specifies the resource assigned to this scheduled activity.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Event No.", "Schedule Date", "Start Time")
        {
        }
    }
}
