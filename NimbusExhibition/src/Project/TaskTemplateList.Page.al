namespace Nubimancy.Exhibition.Project;

page 82031 TaskTemplateList
{
    Caption = 'Task Templates';
    PageType = List;
    SourceTable = TaskTemplate;
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = TaskTemplateList;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for this task template.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the task template.';
                }
                field(ConservationContext; Rec.ConservationContext)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the conservation context or special considerations for this task type.';
                }
                field(EstimatedDurationDays; Rec.EstimatedDurationDays)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated duration in days for tasks created from this template.';
                }
                field(RequiresApproval; Rec.RequiresApproval)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether tasks created from this template require approval before completion.';
                }
                field(DefaultPriority; Rec.DefaultPriority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default priority level for tasks created from this template.';
                }
            }
        }
    }
}
