namespace Nubimancy.Exhibition.Education;

using Microsoft.CRM.Contact;

/// <summary>
/// Tracks participant enrollment in educational program sessions including
/// enrollment status, attendance, and completion scores.
/// </summary>
table 82041 "Program Enrollment"
{
    Caption = 'Program Enrollment';
    DataClassification = CustomerContent;
    DrillDownPageId = "Program Enrollment List";
    LookupPageId = "Program Enrollment List";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique identifier for this enrollment record.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(10; "Program No."; Code[20])
        {
            Caption = 'Program No.';
            ToolTip = 'Specifies the service order number for the educational program.';
            DataClassification = CustomerContent;
        }
        field(11; "Session Entry No."; Integer)
        {
            Caption = 'Session Entry No.';
            ToolTip = 'Specifies the entry number of the program session for this enrollment.';
            DataClassification = CustomerContent;
        }
        field(20; "Participant Contact No."; Code[20])
        {
            Caption = 'Participant Contact No.';
            ToolTip = 'Specifies the contact number of the participant enrolled in this session.';
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(21; "Participant Name"; Text[100])
        {
            Caption = 'Participant Name';
            ToolTip = 'Specifies the name of the participant enrolled in this session.';
            DataClassification = CustomerContent;
        }
        field(30; "Enrollment Date"; Date)
        {
            Caption = 'Enrollment Date';
            ToolTip = 'Specifies the date when the participant enrolled in the session.';
            DataClassification = CustomerContent;
        }
        field(40; Status; Option)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the enrollment status (Enrolled, Attended, Completed, or Withdrawn).';
            DataClassification = CustomerContent;
            OptionMembers = " ",Enrolled,Attended,Completed,Withdrawn;
            OptionCaption = ' ,Enrolled,Attended,Completed,Withdrawn';
        }
        field(50; "Completion Score"; Decimal)
        {
            Caption = 'Completion Score';
            ToolTip = 'Specifies the score or grade achieved by the participant upon completion.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(SessionKey; "Session Entry No.", "Participant Contact No.")
        {
        }
        key(ProgramKey; "Program No.", "Enrollment Date")
        {
        }
    }
}
