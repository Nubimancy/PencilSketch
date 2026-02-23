namespace Nubimancy.MultiPlanar.Apprenticeship;

using Nubimancy.CoreFoundation.Guild;

codeunit 59006 ApprenticeCompletionHandler
{
    /// <summary>
    /// Handles enchanting apprenticeship programme completion.
    /// On completion, writes a GuildMemberCertification record in NimbusCore so that
    /// the certified enchanter appears in cross-guild certification queries.
    /// </summary>

    /// <summary>
    /// Completes an apprenticeship registration, records the actual completion date,
    /// updates status to Completed, and issues a GuildMemberCertification in NimbusCore.
    /// Call this when all required progression stages and supervision hours are satisfied.
    /// </summary>
    procedure CompleteApprenticeship(RegistrationNo: Code[20])
    var
        Registration: Record ApprenticeRegistration;
    begin
        Registration.Get(RegistrationNo);
        CheckCompletionPreconditions(Registration);

        Registration.ActualCompletionDate := Today();
        Registration.Status := Registration.Status::Completed;
        Registration.Modify(true);

        IssueCertification(Registration);
    end;

    /// <summary>
    /// Validates that the registration is in Active status and has at least one
    /// signed-off supervision session before allowing completion.
    /// </summary>
    local procedure CheckCompletionPreconditions(Registration: Record ApprenticeRegistration)
    var
        SupervisionLog: Record PocketDimensionSupervisionLog;
    begin
        if Registration.Status <> Registration.Status::Active then
            Error(NotActiveErr, Registration.RegistrationNo);

        SupervisionLog.SetRange(RegistrationNo, Registration.RegistrationNo);
        SupervisionLog.SetRange(SupervisorSignOff, true);
        if SupervisionLog.IsEmpty() then
            Error(NoSignedOffSessionErr, Registration.RegistrationNo);

        if Registration.CertificationCode = '' then
            Error(NoCertificationCodeErr, Registration.RegistrationNo);
    end;

    /// <summary>
    /// Creates a GuildMemberCertification record in NimbusCore for the completing apprentice.
    /// The certification validity period defaults to 24 months unless the GuildCertification
    /// record specifies a different ValidityPeriod.
    /// </summary>
    local procedure IssueCertification(Registration: Record ApprenticeRegistration)
    var
        MemberCert: Record GuildMemberCertification;
        GuildCertification: Record GuildCertification;
        ValidityMonths: Integer;
    begin
        // Read the validity period from the NimbusCore certification definition
        ValidityMonths := 24; // default fallback
        if GuildCertification.Get(Registration.CertificationCode) then
            if GuildCertification."ValidityPeriod(Months)" > 0 then
                ValidityMonths := GuildCertification."ValidityPeriod(Months)";

        // Avoid duplicate certification records for the same member + certification
        MemberCert.SetRange(GuildCode, Registration.GuildCode);
        MemberCert.SetRange(MemberNo, Registration.GuildMemberNo);
        MemberCert.SetRange(CertificationCode, Registration.CertificationCode);
        if not MemberCert.IsEmpty() then begin
            Message(CertificationAlreadyExistsMsg, Registration.GuildMemberNo, Registration.CertificationCode);
            exit;
        end;

        MemberCert.Init();
        MemberCert.GuildCode := Registration.GuildCode;
        MemberCert.MemberNo := Registration.GuildMemberNo;
        MemberCert.CertificationCode := Registration.CertificationCode;
        MemberCert.CertificationDate := Today();
        MemberCert.ExpiryDate := CalcDate('<' + Format(ValidityMonths) + 'M>', Today());
        MemberCert.Status := CertificationStatus::Active;
        MemberCert.Insert(true);

        // Mark the registration as having issued a certification
        Registration.CertificationIssued := true;
        Registration.Modify(true);

        Message(CertificationIssuedMsg, Registration.GuildMemberNo, Registration.CertificationCode);
    end;

    /// <summary>
    /// Suspends an active apprenticeship (e.g., medical leave or conduct issue).
    /// Does not affect completed or withdrawn registrations.
    /// </summary>
    procedure SuspendApprenticeship(RegistrationNo: Code[20])
    var
        Registration: Record ApprenticeRegistration;
    begin
        Registration.Get(RegistrationNo);
        if Registration.Status <> Registration.Status::Active then
            Error(CannotSuspendErr, Registration.RegistrationNo, Registration.Status);

        Registration.Status := Registration.Status::Suspended;
        Registration.Modify(true);
    end;

    /// <summary>
    /// Reactivates a suspended apprenticeship.
    /// </summary>
    procedure ReactivateApprenticeship(RegistrationNo: Code[20])
    var
        Registration: Record ApprenticeRegistration;
    begin
        Registration.Get(RegistrationNo);
        if Registration.Status <> Registration.Status::Suspended then
            Error(CannotReactivateErr, Registration.RegistrationNo);

        Registration.Status := Registration.Status::Active;
        Registration.Modify(true);
    end;

    var
        NotActiveErr: Label 'Apprenticeship %1 must be Active to complete. Current status prevents completion.', Comment = '%1 = Registration No.';
        NoSignedOffSessionErr: Label 'Apprenticeship %1 has no supervisor-signed-off supervision sessions. At least one signed-off session is required before completion.', Comment = '%1 = Registration No.';
        NoCertificationCodeErr: Label 'Apprenticeship %1 does not have a Certification Code assigned. Set the certification to be awarded before completing the programme.', Comment = '%1 = Registration No.';
        CertificationIssuedMsg: Label 'Guild certification issued for member %1 with certification code %2.', Comment = '%1 = Guild Member No., %2 = Certification Code';
        CertificationAlreadyExistsMsg: Label 'Member %1 already holds certification %2. No duplicate record was created.', Comment = '%1 = Guild Member No., %2 = Certification Code';
        CannotSuspendErr: Label 'Apprenticeship %1 cannot be suspended because its status is %2. Only Active apprenticeships can be suspended.', Comment = '%1 = Registration No., %2 = Status';
        CannotReactivateErr: Label 'Apprenticeship %1 cannot be reactivated because it is not Suspended.', Comment = '%1 = Registration No.';
}
