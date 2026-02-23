namespace Nubimancy.PortalShop.Appointments;

page 61012 ConsultationAppointmentList
{
    Caption = 'Consultation Appointment List';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = ConsultationAppointment;
    AboutTitle = 'Manage staff consultation appointments';
    AboutText = 'Track and manage customer consultation appointments across all portal shop locations. Filter by shop, staff member, or date to view schedules and avoid double-booking. Record consultation outcomes when complete.';

    layout
    {
        area(Content)
        {
            repeater(Appointments)
            {
                field("No."; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the appointment number.';
                    ApplicationArea = All;
                }
                field(ShopLocationCode; Rec.ShopLocationCode)
                {
                    Caption = 'Shop Location';
                    ToolTip = 'Specifies the shop location for this appointment.';
                    ApplicationArea = All;
                }
                field(StaffMemberNo; Rec.StaffMemberNo)
                {
                    Caption = 'Staff Member No.';
                    ToolTip = 'Specifies the staff member conducting the consultation.';
                    ApplicationArea = All;
                }
                field(CustomerNo; Rec.CustomerNo)
                {
                    Caption = 'Customer No.';
                    ToolTip = 'Specifies the customer.';
                    ApplicationArea = All;
                }
                field(AppointmentDate; Rec.AppointmentDate)
                {
                    Caption = 'Appointment Date';
                    ToolTip = 'Specifies the date of the appointment.';
                    ApplicationArea = All;
                }
                field(TimeSlot; Rec.TimeSlot)
                {
                    Caption = 'Time Slot';
                    ToolTip = 'Specifies the start time of the appointment.';
                    ApplicationArea = All;
                }
                field(DurationMinutes; Rec.DurationMinutes)
                {
                    Caption = 'Duration (Min)';
                    ToolTip = 'Specifies the appointment duration in minutes.';
                    ApplicationArea = All;
                }
                field(Topic; Rec.Topic)
                {
                    Caption = 'Topic';
                    ToolTip = 'Specifies the consultation topic.';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the appointment status.';
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ConfirmAppointment)
            {
                Caption = 'Confirm';
                ToolTip = 'Confirms the selected consultation appointment.';
                ApplicationArea = All;
                Image = Approve;

                trigger OnAction()
                var
                    AvailabilityChecker: Codeunit AppointmentAvailabilityChecker;
                begin
                    AvailabilityChecker.ValidateAppointment(Rec);
                    Rec.Validate("Status", Rec.Status::Confirmed);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(CompleteAppointment)
            {
                Caption = 'Complete';
                ToolTip = 'Marks the selected appointment as completed.';
                ApplicationArea = All;
                Image = Completed;

                trigger OnAction()
                begin
                    Rec.Validate("Status", Rec.Status::Completed);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(MarkNoShow)
            {
                Caption = 'No-Show';
                ToolTip = 'Marks the customer as a no-show for this appointment.';
                ApplicationArea = All;
                Image = Warning;

                trigger OnAction()
                begin
                    Rec.Validate("Status", Rec.Status::NoShow);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(CancelAppointment)
            {
                Caption = 'Cancel';
                ToolTip = 'Cancels the selected appointment.';
                ApplicationArea = All;
                Image = Cancel;

                trigger OnAction()
                begin
                    if Confirm(ConfirmCancelLbl, false, Rec."No.") then begin
                        Rec.Validate("Status", Rec.Status::Cancelled);
                        Rec.Modify(true);
                        CurrPage.Update(false);
                    end;
                end;
            }
            action(CheckAvailability)
            {
                Caption = 'Check Staff Availability';
                ToolTip = 'Checks whether the assigned staff member is available for this appointment time slot.';
                ApplicationArea = All;
                Image = Calendar;

                trigger OnAction()
                var
                    AvailabilityChecker: Codeunit AppointmentAvailabilityChecker;
                    IsAvailable: Boolean;
                begin
                    IsAvailable := AvailabilityChecker.IsStaffAvailable(
                        Rec.StaffMemberNo,
                        Rec.ShopLocationCode,
                        Rec.AppointmentDate,
                        Rec.TimeSlot,
                        Rec.DurationMinutes,
                        Rec."No.");

                    if IsAvailable then
                        Message(StaffAvailableLbl, Rec.StaffMemberNo, Rec.AppointmentDate, Rec.TimeSlot)
                    else
                        Message(StaffNotAvailableLbl, Rec.StaffMemberNo, Rec.AppointmentDate, Rec.TimeSlot);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(ConfirmAppointment_Promoted; ConfirmAppointment)
                {
                }
                actionref(CompleteAppointment_Promoted; CompleteAppointment)
                {
                }
                actionref(CancelAppointment_Promoted; CancelAppointment)
                {
                }
                actionref(CheckAvailability_Promoted; CheckAvailability)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Scheduled:
                StatusStyle := 'Ambiguous';
            Rec.Status::Confirmed:
                StatusStyle := 'Favorable';
            Rec.Status::Completed:
                StatusStyle := 'Standard';
            Rec.Status::NoShow:
                StatusStyle := 'Unfavorable';
            Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        AvailabilityChecker: Codeunit AppointmentAvailabilityChecker;
    begin
        Rec.CreatedDate := Today();
        if Rec."No." = '' then
            Rec."No." := GetNextAppointmentNo();
        AvailabilityChecker.ValidateAppointment(Rec);
        exit(true);
    end;

    local procedure GetNextAppointmentNo(): Code[20]
    var
        ConsultationAppointment: Record ConsultationAppointment;
        LastNo: Integer;
    begin
        ConsultationAppointment.SetCurrentKey("No.");
        if ConsultationAppointment.FindLast() then
            Evaluate(LastNo, CopyStr(ConsultationAppointment."No.", 4))
        else
            LastNo := 0;
        exit(StrSubstNo('CA-%1', Format(LastNo + 1, 0, '<Integer,6><Filler Character,0>')));
    end;

    var
        StatusStyle: Text;
        ConfirmCancelLbl: Label 'Are you sure you want to cancel appointment %1?', Comment = '%1 = Appointment No.';
        StaffAvailableLbl: Label 'Staff member %1 is available on %2 at %3.', Comment = '%1 = Staff No., %2 = Date, %3 = Time';
        StaffNotAvailableLbl: Label 'Staff member %1 has a scheduling conflict on %2 at %3. Please choose a different time slot.', Comment = '%1 = Staff No., %2 = Date, %3 = Time';
}
