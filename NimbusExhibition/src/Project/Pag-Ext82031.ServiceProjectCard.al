namespace Nubimancy.Exhibition.Project;

using Microsoft.Projects.Project.Job;

pageextension 82031 "Service Project Card" extends "Job Card"
{
    layout
    {
        addafter(General)
        {
            group(Nubimancy)
            {
                Caption = 'Nubimancy';

                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event number that this project is associated with.';
                }
                field("Conservation Context"; Rec."Conservation Context")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the conservation context or special handling requirements for this project.';
                }
                field("Milestone Count"; Rec."Milestone Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of milestones defined for this project.';
                }
            }
        }
        addafter("Job Tasks")
        {
            part(Milestones; "Project Milestone List")
            {
                ApplicationArea = All;
                SubPageLink = "Job No." = field("No.");
                Caption = 'Project Milestones';
            }
        }
    }
}
