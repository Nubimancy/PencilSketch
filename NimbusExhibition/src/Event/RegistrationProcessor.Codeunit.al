namespace Nubimancy.Exhibition.Event;

using Nubimancy.Exhibition;

codeunit 82011 RegistrationProcessor
{
    var
        EventNotFoundErr: Label 'Event %1 does not exist.';
        RegistrationCreatedMsg: Label 'Registration entry %1 has been created.';

    procedure ProcessRegistration(EventNo: Code[20]; ContactNo: Code[20]; ParticipantName: Text[100]): Integer
    var
        IntEvents: Codeunit IntegrationEvents;
        EventHeader: Record "Event Header";
        RegistrationEntry: Record "Registration Entry";
        EventManagement: Codeunit "Event Management";
        ErrInfo: ErrorInfo;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeProcessRegistration(EventNo, ContactNo, IsHandled);
        if IsHandled then
            exit(0);

        // Validate event exists
        if not EventHeader.Get(EventNo) then begin
            ErrInfo.Title := 'Event Not Found';
            ErrInfo.Message := StrSubstNo(EventNotFoundErr, EventNo);
            ErrInfo.DetailedMessage := 'The specified event does not exist. Please verify the event number and try again.';
            ErrInfo.Collectible := true;
            ErrInfo.AddAction('View Event Details', Codeunit::"Registration Processor", 'ViewEventAction');
            ErrInfo.AddAction('Check Capacity', Codeunit::"Registration Processor", 'CheckCapacityAction');
            Error(ErrInfo);
        end;

        // Create registration entry
        RegistrationEntry.Init();
        RegistrationEntry."Event No." := EventNo;
        RegistrationEntry."Participant Contact No." := ContactNo;
        RegistrationEntry."Participant Name" := ParticipantName;
        RegistrationEntry."Registration Date" := Today();
        RegistrationEntry."Registration Status" := RegistrationEntry."Registration Status"::Pending;
        RegistrationEntry.Insert(true);

        // Fan out to all registered validators before confirming
        ApplyRegistrationValidators(RegistrationEntry);

        // Auto-confirm if capacity available
        if not EventManagement.IsEventAtCapacity(EventNo) then begin
            RegistrationEntry."Registration Status" := RegistrationEntry."Registration Status"::Confirmed;
            RegistrationEntry."Confirmed Date" := Today();
            RegistrationEntry.Modify(true);
        end else begin
            RegistrationEntry."Registration Status" := RegistrationEntry."Registration Status"::Waitlisted;
            RegistrationEntry.Modify(true);
        end;

        Message(RegistrationCreatedMsg, RegistrationEntry."Entry No.");

        IntEvents.OnAfterProcessRegistration(RegistrationEntry);
        exit(RegistrationEntry."Entry No.");
    end;

    local procedure ApplyRegistrationValidators(var RegistrationEntry: Record RegistrationEntry)
    var
        ValidatorOrdinal: Integer;
        ValidatorEnum: Enum RegistrationValidator;
        Validator: Interface IEventRegistrationValidator;
    begin
        foreach ValidatorOrdinal in Enum::RegistrationValidator.Ordinals() do begin
            ValidatorEnum := Enum::RegistrationValidator.FromInteger(ValidatorOrdinal);
            Validator := ValidatorEnum;
            Validator.ValidateRegistration(RegistrationEntry);
        end;
    end;
}
