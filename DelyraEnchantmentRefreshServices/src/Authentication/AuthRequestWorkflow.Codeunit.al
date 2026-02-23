namespace Nubimancy.EnchantRefresh.Authentication;

/// <summary>
/// Manages status transitions and certificate issuance for external authentication requests.
/// Standard progression: Submitted -> InReview -> AwaitingPhysicalInspection (optional) -> Certified | Rejected.
/// A certified request can later be Revoked by revoking its certificate via AuthenticationCertificate.Revoke().
/// </summary>
codeunit 60022 AuthRequestWorkflow
{
    var
        CertAlreadyExistsErr: Label 'An active authentication certificate already exists for request %1.', Comment = '%1 = Request No.';
        RequestNotCertifiableErr: Label 'Request %1 must be In Review or Awaiting Physical Inspection before it can be certified.', Comment = '%1 = Request No.';
        EnchanterRequiredErr: Label 'An enchanter must be assigned before the review can start.';
        AlreadyRejectedOrRevokedErr: Label 'Request %1 is already %2 and cannot be rejected.', Comment = '%1 = Request No., %2 = Status';

    /// Assigns an enchanter and moves the request from Submitted to InReview.
    procedure AssignAndStartReview(var AuthRequest: Record ExternalAuthRequest; EnchanterResourceNo: Code[20])
    begin
        AuthRequest.TestField(Status, AuthRequest.Status::Submitted);
        if EnchanterResourceNo = '' then
            Error(EnchanterRequiredErr);

        AuthRequest.AssignedEnchanter := EnchanterResourceNo;
        AuthRequest.Status := AuthRequest.Status::InReview;
        AuthRequest.Modify(true);
    end;

    /// Flags that a physical inspection is required before certification.
    procedure RequestPhysicalInspection(var AuthRequest: Record ExternalAuthRequest; InspectionDate: Date; LocationCode: Code[10])
    begin
        AuthRequest.TestField(Status, AuthRequest.Status::InReview);
        AuthRequest.Status := AuthRequest.Status::AwaitingPhysicalInspection;
        AuthRequest.PhysicalInspectionDate := InspectionDate;
        AuthRequest.PhysicalInspectionLocation := LocationCode;
        AuthRequest.Modify(true);
    end;

    /// Certifies the item as authentic and issues an authentication certificate.
    /// ValidityDays = 0 means the certificate does not expire.
    /// Returns the new certificate number.
    procedure CertifyRequest(var AuthRequest: Record ExternalAuthRequest; ResultDescription: Text[100]; ValidityDays: Integer): Code[20]
    var
        Certificate: Record AuthenticationCertificate;
        NewCertNo: Code[20];
    begin
        if not (AuthRequest.Status in [AuthRequest.Status::InReview, AuthRequest.Status::AwaitingPhysicalInspection]) then
            Error(RequestNotCertifiableErr, AuthRequest.RequestNo);

        Certificate.SetRange(AuthRequestNo, AuthRequest.RequestNo);
        Certificate.SetRange(Revoked, false);
        if not Certificate.IsEmpty() then
            Error(CertAlreadyExistsErr, AuthRequest.RequestNo);

        NewCertNo := GenerateCertificateNo(AuthRequest.RequestNo);

        Certificate.Init();
        Certificate.CertificateNo := NewCertNo;
        Certificate.AuthRequestNo := AuthRequest.RequestNo;
        Certificate.Result := ResultDescription;
        Certificate.CertificateDate := Today();
        Certificate.IssuedBy := AuthRequest.AssignedEnchanter;
        Certificate.AuthenticationScope := AuthRequest.AuthenticationScope;
        if ValidityDays > 0 then
            Certificate.ValidUntil := Today() + ValidityDays;
        Certificate.Insert(true);

        AuthRequest.Status := AuthRequest.Status::Certified;
        AuthRequest.Modify(true);

        exit(NewCertNo);
    end;

    /// Rejects the authentication request with a reason.
    procedure RejectRequest(var AuthRequest: Record ExternalAuthRequest; RejectionReason: Text[250])
    begin
        if AuthRequest.Status in [AuthRequest.Status::Rejected, AuthRequest.Status::Revoked] then
            Error(AlreadyRejectedOrRevokedErr, AuthRequest.RequestNo, Format(AuthRequest.Status));

        if AuthRequest.Status = AuthRequest.Status::Certified then
            Error('Cannot reject a certified request. Revoke the certificate instead.');

        AuthRequest.Status := AuthRequest.Status::Rejected;
        if RejectionReason <> '' then
            AuthRequest.Notes := CopyStr(
                AuthRequest.Notes + ' | Rejected: ' + RejectionReason, 1, MaxStrLen(AuthRequest.Notes));
        AuthRequest.Modify(true);
    end;

    local procedure GenerateCertificateNo(RequestNo: Code[20]): Code[20]
    begin
        // Default: derive a certificate number from the request number and today's date.
        // Production implementations should use a No. Series from a setup table.
        exit(CopyStr('CERT-' + RequestNo, 1, 20));
    end;
}
