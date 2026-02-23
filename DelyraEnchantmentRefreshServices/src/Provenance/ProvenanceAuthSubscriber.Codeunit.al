namespace Nubimancy.EnchantmentRefreshServices.Integration;

/// <summary>
/// Subscribes to WeltinaPatronAuctionManagement's OnAuctionLotProvenanceReady integration event
/// and creates a ProvenanceAuthRecord in DelyraEnchantmentRefreshServices to initiate the
/// DIM-CERT certification workflow.
///
/// This codeunit is the Delyra-side handler for GAP-003: whenever Weltina finalises an auction
/// lot with magical component provenance, Delyra's authentication team is automatically notified
/// and a trackable certification record is created — buyers receive a Delyra-issued certificate
/// alongside their auction purchase.
/// </summary>
codeunit 60031 ProvenanceAuthSubscriber
{
    /// <summary>
    /// Handles OnAuctionLotProvenanceReady from WeltinaPatronAuctionManagement.
    /// Creates a new ProvenanceAuthRecord and starts the certification workflow at status Received.
    /// The publisher is codeunit 57799 (IntegrationEvents in WeltinaPatronAuctionManagement).
    /// </summary>
    [EventSubscriber(ObjectType::Codeunit, 57799, 'OnAuctionLotProvenanceReady', '', false, false)]
    local procedure HandleAuctionLotProvenanceReady(
        LotNo: Code[20];
        SpeciesCode: Code[20];
        ComponentType: Text[50];
        HarvestDate: Date;
        SustainabilityCertified: Boolean;
        CollectionMethod: Text[100];
        OriginRegion: Text[100])
    var
        ProvenanceAuthRec: Record ProvenanceAuthRecord;
        AuthNo: Code[20];
    begin
        AuthNo := GenerateAuthNo();

        ProvenanceAuthRec.Init();
        ProvenanceAuthRec.AuthNo := AuthNo;
        ProvenanceAuthRec.SourceHero := 'Weltina';
        ProvenanceAuthRec.SourceLotNo := LotNo;
        ProvenanceAuthRec.ComponentType := ComponentType;
        ProvenanceAuthRec.SpeciesCode := SpeciesCode;
        ProvenanceAuthRec.HarvestDate := HarvestDate;
        ProvenanceAuthRec.SustainabilityCertified := SustainabilityCertified;
        ProvenanceAuthRec.CollectionMethod := CollectionMethod;
        ProvenanceAuthRec.OriginRegion := OriginRegion;
        ProvenanceAuthRec.CertificationStatus := ProvenanceCertificationStatus::Received;
        ProvenanceAuthRec.ReceivedDateTime := CurrentDateTime();
        ProvenanceAuthRec.Insert(true);
    end;

    /// <summary>
    /// Issues a DIM-CERT certificate for a ProvenanceAuthRecord that has passed review.
    /// Advances status to Certified and assigns the certificate number.
    /// </summary>
    /// <param name="AuthNo">The auth record to certify.</param>
    /// <param name="CertificateNo">The certificate number to assign (e.g., "DIM-CERT-0001").</param>
    procedure IssueCertificate(AuthNo: Code[20]; CertificateNo: Code[20])
    var
        ProvenanceAuthRec: Record ProvenanceAuthRecord;
        RecordNotFoundErr: Label 'Provenance authentication record %1 was not found.', Comment = '%1 = Auth No.';
        AlreadyCertifiedErr: Label 'Provenance authentication record %1 is already certified or closed. Current status: %2.', Comment = '%1 = Auth No., %2 = Status';
    begin
        if not ProvenanceAuthRec.Get(AuthNo) then
            Error(RecordNotFoundErr, AuthNo);

        if ProvenanceAuthRec.CertificationStatus in [
            ProvenanceCertificationStatus::Certified,
            ProvenanceCertificationStatus::Rejected,
            ProvenanceCertificationStatus::Revoked]
        then
            Error(AlreadyCertifiedErr, AuthNo, ProvenanceAuthRec.CertificationStatus);

        ProvenanceAuthRec.CertificationStatus := ProvenanceCertificationStatus::Certified;
        ProvenanceAuthRec.CertificateNo := CertificateNo;
        ProvenanceAuthRec.Modify(true);
    end;

    /// <summary>
    /// Rejects a provenance authentication request that could not be verified.
    /// </summary>
    /// <param name="AuthNo">The auth record to reject.</param>
    procedure RejectAuthentication(AuthNo: Code[20])
    var
        ProvenanceAuthRec: Record ProvenanceAuthRecord;
        RecordNotFoundErr: Label 'Provenance authentication record %1 was not found.', Comment = '%1 = Auth No.';
    begin
        if not ProvenanceAuthRec.Get(AuthNo) then
            Error(RecordNotFoundErr, AuthNo);

        ProvenanceAuthRec.CertificationStatus := ProvenanceCertificationStatus::Rejected;
        ProvenanceAuthRec.Modify(true);
    end;

    /// <summary>
    /// Generates a unique sequential auth number.
    /// Format: AUTH-000001, AUTH-000002, etc.
    /// Reads the last existing ProvenanceAuthRecord, extracts and increments the trailing number.
    /// Falls back to AUTH-000001 when no records exist yet.
    /// </summary>
    local procedure GenerateAuthNo(): Code[20]
    var
        ProvenanceAuthRec: Record ProvenanceAuthRecord;
        LastNo: Integer;
        NextNo: Integer;
        NumberText: Text[6];
    begin
        LastNo := 0;
        ProvenanceAuthRec.SetCurrentKey(AuthNo);
        if ProvenanceAuthRec.FindLast() then
            if Evaluate(LastNo, CopyStr(ProvenanceAuthRec.AuthNo, 6)) then;  // strip 'AUTH-' prefix

        NextNo := LastNo + 1;
        NumberText := Format(NextNo);
        while StrLen(NumberText) < 6 do
            NumberText := '0' + NumberText;

        exit(CopyStr('AUTH-' + NumberText, 1, 20));
    end;
}
