namespace Nubimancy.MultiPlanar.Apprenticeship;

page 59009 SupervisionLogFactBox
{
    Caption = 'Supervision Log';
    PageType = ListPart;
    SourceTable = PocketDimensionSupervisionLog;
    ApplicationArea = 'Nubimancy-Workshop';

    layout
    {
        area(Content)
        {
            repeater(Sessions)
            {
                field(LogEntryNo; Rec.LogEntryNo)
                {
                    Caption = 'Entry No.';
                    ToolTip = 'Specifies the session entry number.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    Visible = false;
                }
                field(SupervisionDate; Rec.SupervisionDate)
                {
                    Caption = 'Date';
                    ToolTip = 'Specifies the date of the supervision session.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(WorkCentreCode; Rec.WorkCentreCode)
                {
                    Caption = 'Work Centre';
                    ToolTip = 'Specifies the dimensional work centre used.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(HoursWorked; Rec.HoursWorked)
                {
                    Caption = 'Hours';
                    ToolTip = 'Specifies real-world hours worked in the pocket dimension.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(SupervisorSignOff; Rec.SupervisorSignOff)
                {
                    Caption = 'Signed Off';
                    ToolTip = 'Specifies whether the supervisor has signed off this session.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
            }
        }
    }
}
