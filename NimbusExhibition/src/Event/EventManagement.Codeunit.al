namespace Nubimancy.Exhibition.Event;

codeunit 82010 "Event Management"
{
    var
        CapacityExceededErr: Label 'Event %1 has reached its capacity of %2 participants.';
        InvalidStatusTransitionErr: Label 'Cannot change status from %1 to %2.';
        RegistrationConfirmedMsg: Label 'Registration has been confirmed.';
        RegistrationWaitlistedMsg: Label 'Registration has been added to the waitlist as the event is at capacity.';

    procedure ConfirmRegistration(var RegistrationEntry: Record "Registration Entry")
    var
        EventHeader: Record "Event Header";
    begin
        if RegistrationEntry."Registration Status" = RegistrationEntry."Registration Status"::Confirmed then
            exit;

        if not EventHeader.Get(RegistrationEntry."Event No.") then
            exit;

        if IsEventAtCapacity(RegistrationEntry."Event No.") then begin
            RegistrationEntry."Registration Status" := RegistrationEntry."Registration Status"::Waitlisted;
            RegistrationEntry.Modify(true);
            Message(RegistrationWaitlistedMsg);
        end else begin
            RegistrationEntry."Registration Status" := RegistrationEntry."Registration Status"::Confirmed;
            RegistrationEntry."Confirmed Date" := Today();
            RegistrationEntry.Modify(true);
            Message(RegistrationConfirmedMsg);
        end;
    end;

    procedure UpdateEventStatus(var EventHeader: Record "Event Header"; NewStatus: Enum EventStatus)
    var
        OldStatus: Enum EventStatus;
    begin
        OldStatus := EventHeader."Event Status";

        // Validate status transitions
        case OldStatus of
            OldStatus::" ":
                if not (NewStatus in [NewStatus::Planning]) then
                    Error(InvalidStatusTransitionErr, OldStatus, NewStatus);
            OldStatus::Planning:
                if not (NewStatus in [NewStatus::Open, NewStatus::Cancelled]) then
                    Error(InvalidStatusTransitionErr, OldStatus, NewStatus);
            OldStatus::Open:
                if not (NewStatus in [NewStatus::Active, NewStatus::Cancelled]) then
                    Error(InvalidStatusTransitionErr, OldStatus, NewStatus);
            OldStatus::Active:
                if not (NewStatus in [NewStatus::Completed, NewStatus::Cancelled]) then
                    Error(InvalidStatusTransitionErr, OldStatus, NewStatus);
            OldStatus::Completed:
                Error(InvalidStatusTransitionErr, OldStatus, NewStatus);
            OldStatus::Cancelled:
                Error(InvalidStatusTransitionErr, OldStatus, NewStatus);
        end;

        EventHeader."Event Status" := NewStatus;
        EventHeader.Modify(true);
    end;

    procedure IsEventAtCapacity(EventNo: Code[20]): Boolean
    var
        EventHeader: Record "Event Header";
    begin
        if not EventHeader.Get(EventNo) then
            exit(false);

        if EventHeader.Capacity = 0 then
            exit(false);

        EventHeader.CalcFields("Current Registrations");
        exit(EventHeader."Current Registrations" >= EventHeader.Capacity);
    end;
}
