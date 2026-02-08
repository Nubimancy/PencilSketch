namespace Nubimancy.Exhibition.Project;

table 82031 TaskTemplate
{
    Caption = 'Task Template';
    DataClassification = CustomerContent;
    LookupPageId = TaskTemplateList;
    DrillDownPageId = TaskTemplateList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for this task template.';
        }
        field(10; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the task template.';
        }
        field(20; ConservationContext; Text[250])
        {
            Caption = 'Conservation Context';
            ToolTip = 'Specifies the conservation context or special considerations for this task type.';
        }
        field(30; EstimatedDurationDays; Decimal)
        {
            Caption = 'Estimated Duration Days';
            ToolTip = 'Specifies the estimated duration in days for tasks created from this template.';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }
        field(40; RequiresApproval; Boolean)
        {
            Caption = 'Requires Approval';
            ToolTip = 'Specifies whether tasks created from this template require approval before completion.';
        }
        field(50; DefaultPriority; Integer)
        {
            Caption = 'Default Priority';
            ToolTip = 'Specifies the default priority level for tasks created from this template.';
            MinValue = 0;
            MaxValue = 10;
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
    }
}
