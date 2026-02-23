namespace Nubimancy.FighterProgression.SecurityConsulting;

page 54031 SecurityGuardAssignmentSubform
{
    ApplicationArea = All;
    Caption = 'Guard Assignments';
    PageType = ListPart;
    SourceTable = SecurityGuardAssignment;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(LineNo.; Rec.LineNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line number.';
                }
                field(GuildMemberNo.; Rec.GuildMemberNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the guild member resource number.';
                }
                field(GuardName; Rec.GuardName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the guard name.';
                }
                field(Role; Rec.Role)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the security role.';
                }
                field(AssignedZone; Rec.AssignedZone)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assigned venue zone.';
                }
                field(ShiftStart; Rec.ShiftStart)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the shift start time.';
                }
                field(ShiftEnd; Rec.ShiftEnd)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the shift end time.';
                }
                field(ClearedForHighThreat; Rec.ClearedForHighThreat)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the guard is cleared for high/critical threat events.';
                }
                field(CheckedIn; Rec.CheckedIn)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the guard has checked in.';
                    StyleExpr = CheckInStyle;
                }
                field(CheckInTime; Rec.CheckInTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the check-in time.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any notes for this assignment.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CheckIn)
            {
                ApplicationArea = All;
                Caption = 'Check In Guard';
                Image = TimeSheet;
                ToolTip = 'Record the guard as checked in for their shift.';
                Enabled = not Rec.CheckedIn;

                trigger OnAction()
                begin
                    Rec.CheckedIn := true;
                    Rec.CheckInTime := Time();
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    var
        CheckInStyle: Text;

    trigger OnAfterGetRecord()
    begin
        if Rec.CheckedIn then
            CheckInStyle := 'Favorable'
        else
            CheckInStyle := 'Standard';
    end;
}
