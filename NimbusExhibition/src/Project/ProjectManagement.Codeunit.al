namespace Nubimancy.Exhibition.Project;

using Nubimancy.Exhibition;

codeunit 82030 ProjectManagement
{
    procedure UpdateMilestoneStatus(EntryNo: Integer; NewStatus: Integer)
    var
        IntEvents: Codeunit IntegrationEvents;
        ProjectMilestone: Record "Project Milestone";
        ErrInfo: ErrorInfo;
        MilestoneNotExistErr: Label 'Milestone %1 does not exist.', Comment = '%1 = Entry No.';
        OldStatus: Integer;
        IsHandled: Boolean;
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

        OldStatus := ProjectMilestone.Status;

        IntEvents.OnBeforeUpdateMilestoneStatus(EntryNo, NewStatus, IsHandled);
        if IsHandled then
            exit;

        ProjectMilestone.Status := NewStatus;

        // If marking as completed, set the completed date
        if NewStatus = ProjectMilestoneStatus::Completed.AsInteger() then begin
            if ProjectMilestone."Completed Date" = 0D then
                ProjectMilestone."Completed Date" := Today();
        end else begin
            // If changing from completed to another status, clear completed date
            if ProjectMilestone."Completed Date" <> 0D then
                ProjectMilestone."Completed Date" := 0D;
        end;

        ProjectMilestone.Modify(true);

        IntEvents.OnAfterUpdateMilestoneStatus(ProjectMilestone, OldStatus);
    end;

    procedure GetNextMilestone(JobNo: Code[20]): Integer
    var
        IntEvents: Codeunit IntegrationEvents;
        ProjectMilestone: Record "Project Milestone";
        MilestoneEntryNo: Integer;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeGetNextMilestone(JobNo, MilestoneEntryNo, IsHandled);
        if IsHandled then
            exit(MilestoneEntryNo);

        // Find the next pending milestone by sequence order
        ProjectMilestone.SetRange("Job No.", JobNo);
        ProjectMilestone.SetFilter(Status, '%1|%2', ProjectMilestoneStatus::" ", ProjectMilestoneStatus::Pending);
        ProjectMilestone.SetCurrentKey("Job No.", "Sequence Order");
        ProjectMilestone.SetLoadFields("Entry No.");
        if ProjectMilestone.FindFirst() then
            MilestoneEntryNo := ProjectMilestone."Entry No."
        else
            MilestoneEntryNo := 0;

        IntEvents.OnAfterGetNextMilestone(JobNo, MilestoneEntryNo);
        exit(MilestoneEntryNo);
    end;

    procedure IsProjectOnTrack(JobNo: Code[20]): Boolean
    var
        IntEvents: Codeunit IntegrationEvents;
        ProjectMilestone: Record "Project Milestone";
        OverdueMilestones: Integer;
        IsOnTrack: Boolean;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeIsProjectOnTrack(JobNo, IsOnTrack, IsHandled);
        if IsHandled then
            exit(IsOnTrack);

        // Check if there are any overdue milestones
        ProjectMilestone.SetRange("Job No.", JobNo);
        ProjectMilestone.SetRange(Status, ProjectMilestoneStatus::Overdue);
        OverdueMilestones := ProjectMilestone.Count();

        // Also check for milestones that are past their date but not completed
        ProjectMilestone.Reset();
        ProjectMilestone.SetRange("Job No.", JobNo);
        ProjectMilestone.SetFilter(Status, '<>%1', ProjectMilestoneStatus::Completed);
        ProjectMilestone.SetFilter("Milestone Date", '<%1', Today());
        if ProjectMilestone.FindSet() then
            repeat
                OverdueMilestones += 1;
            until ProjectMilestone.Next() = 0;

        IsOnTrack := (OverdueMilestones = 0);

        IntEvents.OnAfterIsProjectOnTrack(JobNo, IsOnTrack);
        exit(IsOnTrack);
    end;
}
