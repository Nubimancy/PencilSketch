namespace Nubimancy.Exhibition.Project;

codeunit 82030 "Project Management"
{
    procedure UpdateMilestoneStatus(EntryNo: Integer; NewStatus: Integer)
    var
        ProjectMilestone: Record "Project Milestone";
        ErrInfo: ErrorInfo;
        MilestoneNotExistErr: Label 'Milestone %1 does not exist.', Comment = '%1 = Entry No.';
    begin
        if not ProjectMilestone.Get(EntryNo) then begin
            ErrInfo.Title := 'Milestone Not Found';
            ErrInfo.Message := StrSubstNo(MilestoneNotExistErr, EntryNo);
            ErrInfo.DetailedMessage := 'The specified project milestone could not be found. It may have been deleted or the entry number is incorrect.';
            ErrInfo.Collectible := true;
            ErrInfo.AddAction('View Event Details', Codeunit::"Project Management", 'ViewEventAction');
            ErrInfo.AddAction('Edit Event', Codeunit::"Project Management", 'EditEventAction');
            Error(ErrInfo);
        end;

        ProjectMilestone.Status := NewStatus;

        // If marking as completed, set the completed date
        if NewStatus = ProjectMilestone.Status::Completed then begin
            if ProjectMilestone."Completed Date" = 0D then
                ProjectMilestone."Completed Date" := Today();
        end else begin
            // If changing from completed to another status, clear completed date
            if ProjectMilestone."Completed Date" <> 0D then
                ProjectMilestone."Completed Date" := 0D;
        end;

        ProjectMilestone.Modify(true);
    end;

    procedure GetNextMilestone(JobNo: Code[20]): Integer
    var
        ProjectMilestone: Record "Project Milestone";
    begin
        // Find the next pending milestone by sequence order
        ProjectMilestone.SetRange("Job No.", JobNo);
        ProjectMilestone.SetFilter(Status, '%1|%2', ProjectMilestone.Status::" ", ProjectMilestone.Status::Pending);
        ProjectMilestone.SetCurrentKey("Job No.", "Sequence Order");
        ProjectMilestone.SetLoadFields("Entry No.");
        if ProjectMilestone.FindFirst() then
            exit(ProjectMilestone."Entry No.");

        // No pending milestones found
        exit(0);
    end;

    procedure IsProjectOnTrack(JobNo: Code[20]): Boolean
    var
        ProjectMilestone: Record "Project Milestone";
        OverdueMilestones: Integer;
    begin
        // Check if there are any overdue milestones
        ProjectMilestone.SetRange("Job No.", JobNo);
        ProjectMilestone.SetRange(Status, ProjectMilestone.Status::Overdue);
        OverdueMilestones := ProjectMilestone.Count();

        // Also check for milestones that are past their date but not completed
        ProjectMilestone.Reset();
        ProjectMilestone.SetRange("Job No.", JobNo);
        ProjectMilestone.SetFilter(Status, '<>%1', ProjectMilestone.Status::Completed);
        ProjectMilestone.SetFilter("Milestone Date", '<%1', Today());
        if ProjectMilestone.FindSet() then
            repeat
                OverdueMilestones += 1;
            until ProjectMilestone.Next() = 0;

        exit(OverdueMilestones = 0);
    end;
}
