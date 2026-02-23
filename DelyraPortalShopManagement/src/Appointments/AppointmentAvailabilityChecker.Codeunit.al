namespace Nubimancy.PortalShop.Appointments;

codeunit 61007 AppointmentAvailabilityChecker
{
    Caption = 'Appointment Availability Checker';

    /// <summary>
    /// Validates that a staff member is available (not double-booked) at the requested location and time slot.
    /// Returns true if the slot is available, false if there is a conflict.
    /// </summary>
    procedure IsStaffAvailable(StaffMemberNo: Code[20]; ShopLocationCode: Code[10]; AppointmentDate: Date; TimeSlot: Time; DurationMinutes: Integer; ExcludeAppointmentNo: Code[20]): Boolean
    var
        ConsultationAppointment: Record ConsultationAppointment;
        RequestedEnd: Time;
    begin
        RequestedEnd := TimeSlot + (DurationMinutes * 60000);

        ConsultationAppointment.SetRange(StaffMemberNo, StaffMemberNo);
        ConsultationAppointment.SetRange(ShopLocationCode, ShopLocationCode);
        ConsultationAppointment.SetRange(AppointmentDate, AppointmentDate);
        ConsultationAppointment.SetFilter("Status", '<>%1&<>%2',
            ConsultationAppointment.Status::Cancelled,
            ConsultationAppointment.Status::NoShow);

        if ExcludeAppointmentNo <> '' then
            ConsultationAppointment.SetFilter("No.", '<>%1', ExcludeAppointmentNo);

        if ConsultationAppointment.FindSet() then
            repeat
                if TimeSlotOverlaps(
                    TimeSlot, RequestedEnd,
                    ConsultationAppointment.TimeSlot,
                    ConsultationAppointment.TimeSlot + (ConsultationAppointment.DurationMinutes * 60000))
                then
                    exit(false);
            until ConsultationAppointment.Next() = 0;

        exit(true);
    end;

    /// <summary>
    /// Returns the next available time slot for a staff member at a given location on a given date,
    /// starting from the earliest possible time slot (beginning of business day).
    /// </summary>
    procedure FindNextAvailableSlot(StaffMemberNo: Code[20]; ShopLocationCode: Code[10]; AppointmentDate: Date; DurationMinutes: Integer): Time
    var
        ConsultationAppointment: Record ConsultationAppointment;
        CandidateTime: Time;
        SlotIntervalMinutes: Integer;
    begin
        // Start searching from 09:00 in 30-minute increments
        CandidateTime := 090000T;
        SlotIntervalMinutes := 30;

        // Search up to end of business (18:00)
        while CandidateTime < 180000T do begin
            if IsStaffAvailable(StaffMemberNo, ShopLocationCode, AppointmentDate, CandidateTime, DurationMinutes, '') then
                exit(CandidateTime);
            CandidateTime := CandidateTime + (SlotIntervalMinutes * 60000);
        end;

        // No slot found within business hours
        exit(0T);
    end;

    /// <summary>
    /// Validates a new appointment record before it is inserted or modified.
    /// Raises an error if the staff member has a conflicting appointment.
    /// </summary>
    procedure ValidateAppointment(ConsultationAppointment: Record ConsultationAppointment)
    var
        ErrorInfo: ErrorInfo;
    begin
        if ConsultationAppointment.StaffMemberNo = '' then
            exit;

        if not IsStaffAvailable(
            ConsultationAppointment.StaffMemberNo,
            ConsultationAppointment.ShopLocationCode,
            ConsultationAppointment.AppointmentDate,
            ConsultationAppointment.TimeSlot,
            ConsultationAppointment.DurationMinutes,
            ConsultationAppointment."No.")
        then begin
            ErrorInfo.Title := 'Scheduling Conflict';
            ErrorInfo.Message := StrSubstNo(
                StaffDoubleBookedErr,
                ConsultationAppointment.StaffMemberNo,
                ConsultationAppointment.AppointmentDate,
                ConsultationAppointment.TimeSlot);
            ErrorInfo.AddAction('Find Next Available Slot', Codeunit::"Appointment Availability Checker", 'OpenAvailabilityView');
            Error(ErrorInfo);
        end;
    end;

    /// <summary>
    /// Returns the count of appointments for a staff member at a location on a given date.
    /// </summary>
    procedure GetAppointmentCountForDay(StaffMemberNo: Code[20]; ShopLocationCode: Code[10]; AppointmentDate: Date): Integer
    var
        ConsultationAppointment: Record ConsultationAppointment;
    begin
        ConsultationAppointment.SetRange(StaffMemberNo, StaffMemberNo);
        ConsultationAppointment.SetRange(ShopLocationCode, ShopLocationCode);
        ConsultationAppointment.SetRange(AppointmentDate, AppointmentDate);
        ConsultationAppointment.SetFilter("Status", '<>%1&<>%2',
            ConsultationAppointment.Status::Cancelled,
            ConsultationAppointment.Status::NoShow);
        exit(ConsultationAppointment.Count());
    end;

    local procedure TimeSlotOverlaps(StartA: Time; EndA: Time; StartB: Time; EndB: Time): Boolean
    begin
        // Two time slots overlap if one starts before the other ends
        exit((StartA < EndB) and (StartB < EndA));
    end;

    var
        StaffDoubleBookedErr: Label 'Staff member %1 already has an appointment on %2 at %3. Please choose a different time slot.', Comment = '%1 = Staff Member No., %2 = Date, %3 = Time';
}
