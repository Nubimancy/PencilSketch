namespace Nubimancy.Exhibition.Project;

using Microsoft.Projects.Project.Job;
using Nubimancy.Exhibition.Event;

tableextension 82020 "Job" extends Job
{
    fields
    {
        field(82010; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event number that this project is associated with.';
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(82011; "Conservation Context"; Text[100])
        {
            Caption = 'Conservation Context';
            ToolTip = 'Specifies the conservation context or special handling requirements for this project.';
            DataClassification = CustomerContent;
        }
        field(82012; "Milestone Count"; Integer)
        {
            Caption = 'Milestone Count';
            ToolTip = 'Specifies the total number of milestones defined for this project.';
            FieldClass = FlowField;
            CalcFormula = count("Project Milestone" where("Job No." = field("No.")));
            Editable = false;
        }
    }
}
