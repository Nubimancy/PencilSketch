namespace Nubimancy.Exhibition.Project;

using Microsoft.Projects.Project.Job;

tableextension 82021 JobTask extends "Job Task"
{
    fields
    {
        field(82010; TaskTemplateCode; Code[20])
        {
            Caption = 'Task Template Code';
            ToolTip = 'Specifies the template code used to create this task.';
            DataClassification = CustomerContent;
            TableRelation = TaskTemplate;
        }
        field(82011; DependencyTaskNo.; Code[20])
        {
            Caption = 'Dependency Task No.';
            ToolTip = 'Specifies the task number that must be completed before this task can start.';
            DataClassification = CustomerContent;
        }
        field(82012; ApprovalRequired; Boolean)
        {
            Caption = 'Approval Required';
            ToolTip = 'Specifies whether this task requires approval before it can be marked as complete.';
            DataClassification = CustomerContent;
        }
        field(82013; ApprovalStatus; Option)
        {
            Caption = 'Approval Status';
            ToolTip = 'Specifies the approval status of this task.';
            OptionMembers = " ",Pending,Approved,Rejected;
            OptionCaption = ' ,Pending,Approved,Rejected';
            DataClassification = CustomerContent;
        }
    }
}
