namespace Nubimancy.Exhibition.Event;

table 82011 EventScheduleEntry
{
    Caption = 'Event Schedule Entry';
    DataClassification = CustomerContent;
    DataCaptionFields = "Event No.", Description;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique identifier for the schedule entry.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; EventNo.; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event number this schedule entry belongs to.';
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(3; ScheduleDate; Date)
        {
            Caption = 'Schedule Date';
            ToolTip = 'Specifies the date of the scheduled activity.';
            DataClassification = CustomerContent;
        }
        field(4; StartTime; Time)
        {
            Caption = 'Start Time';
            ToolTip = 'Specifies the start time of the scheduled activity.';
            DataClassification = CustomerContent;
        }
        field(5; EndTime; Time)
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
        field(7; LocationCode; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location code for the scheduled activity.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(8; ResourceNo.; Code[20])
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
