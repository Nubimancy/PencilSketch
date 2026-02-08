namespace Nubimancy.Exhibition.Project;

enum 82030 ProjectMilestoneStatus
{
    Extensible = true;
    Caption = 'Project Milestone Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Pending)
    {
        Caption = 'Pending';
    }
    value(2; InProgress)
    {
        Caption = 'In Progress';
    }
    value(3; Completed)
    {
        Caption = 'Completed';
    }
    value(4; Overdue)
    {
        Caption = 'Overdue';
    }
}
