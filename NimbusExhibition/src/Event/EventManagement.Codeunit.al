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
        ErrInfo: ErrorInfo;
    begin
        OldStatus := EventHeader."Event Status";

        // Validate status transitions
        case OldStatus of
            OldStatus::" ":
                if not (NewStatus in [NewStatus::Planning]) then begin
                    ErrInfo.Title := 'Invalid Status Transition';
                    ErrInfo.Message := StrSubstNo(InvalidStatusTransitionErr, OldStatus, NewStatus);
                    ErrInfo.DetailedMessage := 'Events with blank status can only transition to Planning status.';
                    ErrInfo.Collectible := true;
                    ErrInfo.AddAction('View Event Details', Codeunit::"Event Management", 'ViewEventAction');
                    ErrInfo.AddAction('Edit Event', Codeunit::"Event Management", 'EditEventAction');
                    Error(ErrInfo);
                end;
            OldStatus::Planning:
                if not (NewStatus in [NewStatus::Open, NewStatus::Cancelled]) then begin
                    ErrInfo.Title := 'Invalid Status Transition';
                    ErrInfo.Message := StrSubstNo(InvalidStatusTransitionErr, OldStatus, NewStatus);
                    ErrInfo.DetailedMessage := 'Events in Planning status can only transition to Open or Cancelled status.';
                    ErrInfo.Collectible := true;
                    ErrInfo.AddAction('View Event Details', Codeunit::"Event Management", 'ViewEventAction');
                    ErrInfo.AddAction('Edit Event', Codeunit::"Event Management", 'EditEventAction');
                    Error(ErrInfo);
                end;
            OldStatus::Open:
                if not (NewStatus in [NewStatus::Active, NewStatus::Cancelled]) then begin
                    ErrInfo.Title := 'Invalid Status Transition';
                    ErrInfo.Message := StrSubstNo(InvalidStatusTransitionErr, OldStatus, NewStatus);
                    ErrInfo.DetailedMessage := 'Events in Open status can only transition to Active or Cancelled status.';
                    ErrInfo.Collectible := true;
                    ErrInfo.AddAction('View Event Details', Codeunit::"Event Management", 'ViewEventAction');
                    ErrInfo.AddAction('Edit Event', Codeunit::"Event Management", 'EditEventAction');
                    Error(ErrInfo);
                end;
            OldStatus::Active:
                if not (NewStatus in [NewStatus::Completed, NewStatus::Cancelled]) then begin
                    ErrInfo.Title := 'Invalid Status Transition';
                    ErrInfo.Message := StrSubstNo(InvalidStatusTransitionErr, OldStatus, NewStatus);
                    ErrInfo.DetailedMessage := 'Events in Active status can only transition to Completed or Cancelled status.';
                    ErrInfo.Collectible := true;
                    ErrInfo.AddAction('View Event Details', Codeunit::"Event Management", 'ViewEventAction');
                    ErrInfo.AddAction('Edit Event', Codeunit::"Event Management", 'EditEventAction');
                    Error(ErrInfo);
                end;
            OldStatus::Completed:
                begin
                    ErrInfo.Title := 'Invalid Status Transition';
                    ErrInfo.Message := StrSubstNo(InvalidStatusTransitionErr, OldStatus, NewStatus);
                    ErrInfo.DetailedMessage := 'Events in Completed status cannot transition to any other status.';
                    ErrInfo.Collectible := true;
                    ErrInfo.AddAction('View Event Details', Codeunit::"Event Management", 'ViewEventAction');
                    Error(ErrInfo);
                end;
            OldStatus::Cancelled:
                begin
                    ErrInfo.Title := 'Invalid Status Transition';
                    ErrInfo.Message := StrSubstNo(InvalidStatusTransitionErr, OldStatus, NewStatus);
                    ErrInfo.DetailedMessage := 'Events in Cancelled status cannot transition to any other status.';
                    ErrInfo.Collectible := true;
                    ErrInfo.AddAction('View Event Details', Codeunit::"Event Management", 'ViewEventAction');
                    Error(ErrInfo);
                end;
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

        EventHeader.SetLoadFields(Capacity, "Current Registrations");
        if EventHeader.Capacity = 0 then
            exit(false);

        EventHeader.CalcFields("Current Registrations");
        exit(EventHeader."Current Registrations" >= EventHeader.Capacity);
    end;
}
