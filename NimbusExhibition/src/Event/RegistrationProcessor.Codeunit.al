namespace Nubimancy.Exhibition.Event;

codeunit 82011 "Registration Processor"
{
    var
        EventNotFoundErr: Label 'Event %1 does not exist.';
        RegistrationCreatedMsg: Label 'Registration entry %1 has been created.';

    procedure ProcessRegistration(EventNo: Code[20]; ContactNo: Code[20]; ParticipantName: Text[100]): Integer
    var
        EventHeader: Record "Event Header";
        RegistrationEntry: Record "Registration Entry";
        EventManagement: Codeunit "Event Management";
    begin
        // Validate event exists
        if not EventHeader.Get(EventNo) then
            Error(EventNotFoundErr, EventNo);

        // Create registration entry
        RegistrationEntry.Init();
        RegistrationEntry."Event No." := EventNo;
        RegistrationEntry."Participant Contact No." := ContactNo;
        RegistrationEntry."Participant Name" := ParticipantName;
        RegistrationEntry."Registration Date" := Today();
        RegistrationEntry."Registration Status" := RegistrationEntry."Registration Status"::Pending;
        RegistrationEntry.Insert(true);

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
        exit(RegistrationEntry."Entry No.");
    end;
}
