namespace Nubimancy.FighterProgression.TrainingCamps;

page 54026 TrainingCampRegistrationSubform
{
    ApplicationArea = All;
    Caption = 'Camp Registrations';
    PageType = ListPart;
    SourceTable = TrainingCampRegistration;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(RegistrationNo.; Rec.RegistrationNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the registration number.';
                }
                field(FighterNo.; Rec.FighterNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter resource number.';
                }
                field(FighterName; Rec.FighterName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter name.';
                }
                field(RegistrationDate; Rec.RegistrationDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the registration date.';
                }
                field(AttendanceStatus; Rec.AttendanceStatus)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attendance status.';
                    StyleExpr = AttendanceStyle;
                }
                field(FeeDue; Rec.FeeDue)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fee due.';
                }
                field(FeePaid; Rec.FeePaid)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fee paid.';
                }
                field(CurrencyCode; Rec.CurrencyCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the currency.';
                }
                field(CompletionNotes; Rec.CompletionNotes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies completion notes.';
                }
            }
        }
    }

    var
        AttendanceStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.AttendanceStatus of
            Rec.AttendanceStatus::Attended:
                AttendanceStyle := 'Favorable';
            Rec.AttendanceStatus::NoShow, Rec.AttendanceStatus::Cancelled:
                AttendanceStyle := 'Unfavorable';
            else
                AttendanceStyle := 'Standard';
        end;
    end;
}
