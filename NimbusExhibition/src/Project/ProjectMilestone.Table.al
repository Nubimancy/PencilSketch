namespace Nubimancy.Exhibition.Project;

using Microsoft.Projects.Project.Job;

table 82030 ProjectMilestone
{
    Caption = 'Project Milestone';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique identifier for this milestone entry.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(10; JobNo.; Code[20])
        {
            Caption = 'Job No.';
            ToolTip = 'Specifies the job number that this milestone belongs to.';
            DataClassification = CustomerContent;
            TableRelation = Job."No.";
        }
        field(20; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the milestone.';
            DataClassification = CustomerContent;
        }
        field(30; MilestoneDate; Date)
        {
            Caption = 'Milestone Date';
            ToolTip = 'Specifies the planned date for this milestone.';
            DataClassification = CustomerContent;
        }
        field(31; CompletedDate; Date)
        {
            Caption = 'Completed Date';
            ToolTip = 'Specifies the date when this milestone was completed.';
            DataClassification = CustomerContent;
        }
        field(40; Status; Option)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the milestone.';
            OptionMembers = " ",Pending,"In Progress",Completed,Overdue;
            OptionCaption = ' ,Pending,In Progress,Completed,Overdue';
            DataClassification = CustomerContent;
        }
        field(50; SequenceOrder; Integer)
        {
            Caption = 'Sequence Order';
            ToolTip = 'Specifies the order in which this milestone should be completed.';
            DataClassification = CustomerContent;
        }
        field(60; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes or comments about this milestone.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(JobSequence; "Job No.", "Sequence Order")
        {
        }
        key(JobStatus; "Job No.", Status)
        {
        }
    }
}
