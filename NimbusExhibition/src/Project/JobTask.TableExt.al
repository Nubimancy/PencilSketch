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
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Job No."));

            trigger OnValidate()
            var
                DependentTask: Record "Job Task";
                CircularRefErr: Label 'Circular dependency detected. Task %1 cannot depend on Task %2 because it would create a circular reference.', Comment = '%1 = Current Task No., %2 = Dependency Task No.';
                SelfRefErr: Label 'A task cannot depend on itself.';
                TaskNotFoundErr: Label 'Dependency task %1 does not exist for this job.', Comment = '%1 = Dependency Task No.';
            begin
                if DependencyTaskNo. = '' then
                    exit;

                // Check 1: Self-reference check
                if DependencyTaskNo. = Rec."Job Task No." then
                    Error(SelfRefErr);

                // Check 2: Verify dependency task exists
                if not DependentTask.Get(Rec."Job No.", DependencyTaskNo.) then
                    Error(TaskNotFoundErr, DependencyTaskNo.);

                // Check 3: Circular dependency check
                if HasCircularDependency(Rec."Job No.", DependencyTaskNo., Rec."Job Task No.") then
                    Error(CircularRefErr, Rec."Job Task No.", DependencyTaskNo.);
            end;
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

    local procedure HasCircularDependency(JobNo: Code[20]; CheckTaskNo: Code[20]; OriginalTaskNo: Code[20]): Boolean
    var
        TaskToCheck: Record "Job Task";
        VisitedTasks: List of [Code[20]];
    begin
        // Recursive check for circular dependencies
        // Returns true if CheckTaskNo eventually depends back on OriginalTaskNo
        exit(HasCircularDependencyRecursive(JobNo, CheckTaskNo, OriginalTaskNo, VisitedTasks));
    end;

    local procedure HasCircularDependencyRecursive(JobNo: Code[20]; CheckTaskNo: Code[20]; OriginalTaskNo: Code[20]; var VisitedTasks: List of [Code[20]]): Boolean
    var
        TaskToCheck: Record "Job Task";
    begin
        // Base case: if we've already visited this task, avoid infinite recursion
        if VisitedTasks.Contains(CheckTaskNo) then
            exit(false);

        // Add current task to visited list
        VisitedTasks.Add(CheckTaskNo);

        // Get the task record
        if not TaskToCheck.Get(JobNo, CheckTaskNo) then
            exit(false);

        // If this task has no dependency, no circular reference
        if TaskToCheck.DependencyTaskNo. = '' then
            exit(false);

        // If this task depends on the original task, we have a circular reference
        if TaskToCheck.DependencyTaskNo. = OriginalTaskNo then
            exit(true);

        // Recursively check the dependency chain
        exit(HasCircularDependencyRecursive(JobNo, TaskToCheck.DependencyTaskNo., OriginalTaskNo, VisitedTasks));
    end;
}
