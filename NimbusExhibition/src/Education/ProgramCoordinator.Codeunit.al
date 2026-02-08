namespace Nubimancy.Exhibition.Education;

using Nubimancy.Exhibition;

/// <summary>
/// Provides coordination functions for educational programs including
/// participant enrollment, session capacity management, and session completion.
/// </summary>
codeunit 82040 ProgramCoordinator
{
    /// <summary>
    /// Enrolls a participant in a specific program session.
    /// </summary>
    /// <param name="ProgramNo">The program/service order number.</param>
    /// <param name="SessionEntryNo">The session entry number to enroll in.</param>
    /// <param name="ContactNo">The contact number of the participant.</param>
    /// <param name="ParticipantName">The name of the participant.</param>
    /// <returns>The entry number of the created enrollment record.</returns>
    procedure EnrollParticipant(ProgramNo: Code[20]; SessionEntryNo: Integer; ContactNo: Code[20]; ParticipantName: Text[100]): Integer
    var
        IntEvents: Codeunit IntegrationEvents;
        ProgramEnrollment: Record "Program Enrollment";
        ErrInfo: ErrorInfo;
        SessionFullErr: Label 'Session %1 is full and cannot accept more participants.', Comment = '%1 = Session Entry No.';
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeEnrollParticipant(SessionEntryNo, ContactNo, ParticipantName, IsHandled);
        if IsHandled then
            exit(0);

        if IsSessionFull(SessionEntryNo) then begin
            ErrInfo.Title := 'Session at Capacity';
            ErrInfo.Message := StrSubstNo(SessionFullErr, SessionEntryNo);
            ErrInfo.DetailedMessage := 'The session has reached its maximum participant capacity. Please choose a different session or contact the program coordinator.';
            ErrInfo.Collectible := true;
            ErrInfo.AddAction('View Sessions', Codeunit::"Program Coordinator", 'ViewSessionsAction');
            ErrInfo.AddAction('Check Capacity', Codeunit::"Program Coordinator", 'CheckCapacityAction');
            Error(ErrInfo);
        end;

        ProgramEnrollment.Init();
        ProgramEnrollment."Program No." := ProgramNo;
        ProgramEnrollment."Session Entry No." := SessionEntryNo;
        ProgramEnrollment."Participant Contact No." := ContactNo;
        ProgramEnrollment."Participant Name" := ParticipantName;
        ProgramEnrollment."Enrollment Date" := Today;
        ProgramEnrollment.Status := ProgramEnrollment.Status::Enrolled;
        ProgramEnrollment.Insert(true);

        IntEvents.OnAfterEnrollParticipant(ProgramEnrollment);
        exit(ProgramEnrollment."Entry No.");
    end;

    /// <summary>
    /// Checks if a session has reached its maximum participant capacity.
    /// </summary>
    /// <param name="SessionEntryNo">The session entry number to check.</param>
    /// <returns>True if the session is full, false otherwise.</returns>
    procedure IsSessionFull(SessionEntryNo: Integer): Boolean
    var
        ProgramSession: Record "Program Session";
        ProgramEnrollment: Record "Program Enrollment";
        EnrollmentCount: Integer;
    begin
        if not ProgramSession.Get(SessionEntryNo) then
            exit(false);

        ProgramSession.SetLoadFields("Max Participants");
        if ProgramSession."Max Participants" = 0 then
            exit(false);

        ProgramEnrollment.SetRange("Session Entry No.", SessionEntryNo);
        ProgramEnrollment.SetFilter(Status, '<>%1', ProgramEnrollment.Status::Withdrawn);
        EnrollmentCount := ProgramEnrollment.Count();

        exit(EnrollmentCount >= ProgramSession."Max Participants");
    end;

    /// <summary>
    /// Marks a session as completed and updates all enrolled participants to attended status.
    /// </summary>
    /// <param name="SessionEntryNo">The session entry number to complete.</param>
    procedure CompleteSession(SessionEntryNo: Integer)
    var
        IntEvents: Codeunit IntegrationEvents;
        ProgramSession: Record "Program Session";
        ProgramEnrollment: Record "Program Enrollment";
        ErrInfo: ErrorInfo;
        SessionNotExistErr: Label 'Program session %1 does not exist.', Comment = '%1 = Session Entry No.';
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCompleteSession(SessionEntryNo, IsHandled);
        if IsHandled then
            exit;

        if not ProgramSession.Get(SessionEntryNo) then begin
            ErrInfo.Title := 'Session Not Found';
            ErrInfo.Message := StrSubstNo(SessionNotExistErr, SessionEntryNo);
            ErrInfo.DetailedMessage := 'The specified program session could not be found. It may have been deleted or the entry number is incorrect.';
            ErrInfo.Collectible := true;
            ErrInfo.AddAction('View Program', Codeunit::"Program Coordinator", 'ViewProgramAction');
            ErrInfo.AddAction('Manage Enrollments', Codeunit::"Program Coordinator", 'ManageEnrollmentsAction');
            Error(ErrInfo);
        end;

        ProgramSession.Status := ProgramSession.Status::Completed;
        ProgramSession.Modify(true);

        ProgramEnrollment.SetRange("Session Entry No.", SessionEntryNo);
        ProgramEnrollment.SetRange(Status, ProgramEnrollment.Status::Enrolled);
        if ProgramEnrollment.FindSet(true) then
            repeat
                ProgramEnrollment.Status := ProgramEnrollment.Status::Attended;
                ProgramEnrollment.Modify(true);
            until ProgramEnrollment.Next() = 0;

        IntEvents.OnAfterCompleteSession(ProgramSession);
    end;
}
