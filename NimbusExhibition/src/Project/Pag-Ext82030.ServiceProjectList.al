namespace Nubimancy.Exhibition.Project;

using Microsoft.Projects.Project.Job;

pageextension 82030 "Service Project List" extends "Job List"
{
    layout
    {
        addafter(Description)
        {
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
        }
    }
}
