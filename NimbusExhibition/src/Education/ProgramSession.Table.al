namespace Nubimancy.Exhibition.Education;

using Microsoft.Inventory.Location;
using Microsoft.Projects.Resources.Resource;

/// <summary>
/// Manages individual educational program sessions including scheduling,
/// instructor assignments, and session status tracking.
/// </summary>
table 82040 ProgramSession
{
    Caption = 'Program Session';
    DataClassification = CustomerContent;
    DrillDownPageId = "Program Session Schedule";
    LookupPageId = "Program Session Schedule";

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique identifier for this program session.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(10; ProgramNo.; Code[20])
        {
            Caption = 'Program No.';
            ToolTip = 'Specifies the service order number that this session is linked to.';
            DataClassification = CustomerContent;
        }
        field(20; SessionDate; Date)
        {
            Caption = 'Session Date';
            ToolTip = 'Specifies the date when this session is scheduled.';
            DataClassification = CustomerContent;
        }
        field(21; StartTime; Time)
        {
            Caption = 'Start Time';
            ToolTip = 'Specifies the start time of the session.';
            DataClassification = CustomerContent;
        }
        field(22; EndTime; Time)
        {
            Caption = 'End Time';
            ToolTip = 'Specifies the end time of the session.';
            DataClassification = CustomerContent;
        }
        field(30; InstructorResourceNo.; Code[20])
        {
            Caption = 'Instructor Resource No.';
            ToolTip = 'Specifies the resource number of the instructor conducting this session.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
        }
        field(40; LocationCode; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location where this session will be held.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(50; Topic; Text[100])
        {
            Caption = 'Topic';
            ToolTip = 'Specifies the topic or subject matter covered in this session.';
            DataClassification = CustomerContent;
        }
        field(60; MaxParticipants; Integer)
        {
            Caption = 'Max Participants';
            ToolTip = 'Specifies the maximum number of participants allowed in this session.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(70; Status; Option)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this session (Scheduled, In Progress, Completed, or Cancelled).';
            DataClassification = CustomerContent;
            OptionMembers = " ",Scheduled,InProgress,Completed,Cancelled;
            OptionCaption = ' ,Scheduled,In Progress,Completed,Cancelled';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ProgramKey; "Program No.", "Session Date")
        {
        }
    }
}
