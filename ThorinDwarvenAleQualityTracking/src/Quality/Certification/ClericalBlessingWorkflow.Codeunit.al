namespace Nubimancy.AleQuality.Quality;

using Nubimancy.AleQuality.BarrelTracking;
using Thorin.AleQuality;

/// Validates cleric credentials, records purification blessings, and assigns
/// premium certification tiers to barrels and batches following a successful ritual.
codeunit 62064 ClericalBlessingWorkflow
{
    /// Records a clerical purification blessing for a barrel and optional batch.
    /// Validates cleric credentials before creating the log entry and updating
    /// the certification tier on the associated quality record.
    procedure RecordBlessing(BarrelNo: Code[20]; BatchNo: Code[20]; OfficiatingCleric: Text[100]; ClericCredentialCode: Code[20]; RitualPerformed: Text[100]; ResultNotes: Text[250]): Code[20]
    var
        ClericalPurificationLog: Record ClericalPurificationLog;
        IntEvents: Codeunit IntegrationEvents;
        LogNo: Code[20];
        IsHandled: Boolean;
    begin
        ValidateClericCredentials(ClericCredentialCode, OfficiatingCleric);

        IntEvents.OnBeforeRecordClericalBlessing(BarrelNo, BatchNo, ClericCredentialCode, IsHandled);
        if IsHandled then
            exit('');

        LogNo := GenerateLogNo();

        ClericalPurificationLog.Init();
        ClericalPurificationLog.LogNo := LogNo;
        ClericalPurificationLog.BarrelNo := BarrelNo;
        ClericalPurificationLog.BatchNo := BatchNo;
        ClericalPurificationLog.OfficiatingCleric := OfficiatingCleric;
        ClericalPurificationLog.ClericCredentialCode := ClericCredentialCode;
        ClericalPurificationLog.BlessingDate := Today();
        ClericalPurificationLog.RitualPerformed := RitualPerformed;
        ClericalPurificationLog.Result := ClericalPurificationLog.Result::Blessed;
        ClericalPurificationLog.ResultNotes := ResultNotes;
        ClericalPurificationLog.CertificationTierAssigned := ClericalPurificationLog.CertificationTierAssigned::ClericalBlessing;
        ClericalPurificationLog.Insert(true);

        AssignCertificationTierToQualityRecord(BarrelNo, BatchNo, PremiumCertificationTier::ClericalBlessing);

        IntEvents.OnAfterRecordClericalBlessing(ClericalPurificationLog);
        exit(LogNo);
    end;

    /// Records a rejected blessing when the cleric determines the ale or barrel
    /// does not meet the standards required for purification.
    procedure RecordRejection(BarrelNo: Code[20]; BatchNo: Code[20]; OfficiatingCleric: Text[100]; ClericCredentialCode: Code[20]; RitualPerformed: Text[100]; RejectionReason: Text[250]): Code[20]
    var
        ClericalPurificationLog: Record ClericalPurificationLog;
        IntEvents: Codeunit IntegrationEvents;
        LogNo: Code[20];
        IsHandled: Boolean;
    begin
        ValidateClericCredentials(ClericCredentialCode, OfficiatingCleric);

        IntEvents.OnBeforeRecordClericalBlessing(BarrelNo, BatchNo, ClericCredentialCode, IsHandled);
        if IsHandled then
            exit('');

        LogNo := GenerateLogNo();

        ClericalPurificationLog.Init();
        ClericalPurificationLog.LogNo := LogNo;
        ClericalPurificationLog.BarrelNo := BarrelNo;
        ClericalPurificationLog.BatchNo := BatchNo;
        ClericalPurificationLog.OfficiatingCleric := OfficiatingCleric;
        ClericalPurificationLog.ClericCredentialCode := ClericCredentialCode;
        ClericalPurificationLog.BlessingDate := Today();
        ClericalPurificationLog.RitualPerformed := RitualPerformed;
        ClericalPurificationLog.Result := ClericalPurificationLog.Result::Rejected;
        ClericalPurificationLog.ResultNotes := RejectionReason;
        ClericalPurificationLog.CertificationTierAssigned := ClericalPurificationLog.CertificationTierAssigned::None;
        ClericalPurificationLog.Insert(true);

        IntEvents.OnAfterRecordClericalBlessing(ClericalPurificationLog);
        exit(LogNo);
    end;

    /// Returns the highest certification tier assigned to a barrel across all blessing log entries.
    procedure GetHighestCertificationTier(BarrelNo: Code[20]): Enum PremiumCertificationTier
    var
        ClericalPurificationLog: Record ClericalPurificationLog;
    begin
        ClericalPurificationLog.SetRange(BarrelNo, BarrelNo);
        ClericalPurificationLog.SetRange(Result, ClericalPurificationLog.Result::Blessed);
        if ClericalPurificationLog.FindLast() then
            exit(ClericalPurificationLog.CertificationTierAssigned);
        exit(PremiumCertificationTier::None);
    end;

    /// Returns the count of successful blessings for a barrel.
    procedure GetBlessingCount(BarrelNo: Code[20]): Integer
    var
        ClericalPurificationLog: Record ClericalPurificationLog;
    begin
        ClericalPurificationLog.SetRange(BarrelNo, BarrelNo);
        ClericalPurificationLog.SetRange(Result, ClericalPurificationLog.Result::Blessed);
        exit(ClericalPurificationLog.Count());
    end;

    /// Validates that the cleric credential code is non-empty and the name is provided.
    /// Raises an error if credentials are missing or invalid.
    local procedure ValidateClericCredentials(ClericCredentialCode: Code[20]; OfficiatingCleric: Text[100])
    var
        MissingCredentialErr: Label 'A valid cleric credential code must be provided before recording a purification blessing.';
        MissingClericNameErr: Label 'The name of the officiating cleric must be specified.';
    begin
        if ClericCredentialCode = '' then
            Error(MissingCredentialErr);
        if OfficiatingCleric = '' then
            Error(MissingClericNameErr);
    end;

    /// Updates the premium certification tier on the most recent batch quality record
    /// for the given barrel or batch combination.
    local procedure AssignCertificationTierToQualityRecord(BarrelNo: Code[20]; BatchNo: Code[20]; Tier: Enum PremiumCertificationTier)
    var
        BatchQualityRecord: Record BatchQualityRecord;
    begin
        if BatchNo = '' then
            exit;

        BatchQualityRecord.SetRange(BatchNo, BatchNo);
        if BatchQualityRecord.FindLast() then begin
            // The certification tier is a new field; update is handled via table extension
            // in BatchQualityRecord when PremiumCertificationTier field is added.
            // This call is a hook point for the extension pattern.
            OnAssignCertificationTier(BatchQualityRecord, Tier);
        end;
    end;

    /// Generates a unique log number using the date and an auto-increment suffix.
    local procedure GenerateLogNo(): Code[20]
    var
        ClericalPurificationLog: Record ClericalPurificationLog;
        DatePrefix: Code[8];
        NextSeq: Integer;
    begin
        DatePrefix := Format(Today(), 0, '<Year4><Month,2><Day,2>');
        ClericalPurificationLog.SetFilter(LogNo, DatePrefix + '*');
        if ClericalPurificationLog.FindLast() then
            Evaluate(NextSeq, CopyStr(ClericalPurificationLog.LogNo, 9))
        else
            NextSeq := 0;
        exit(DatePrefix + Format(NextSeq + 1, 4, '<Integer,4><Filler Character,0>'));
    end;

    /// Hook point for assigning the certification tier to a batch quality record.
    /// Subscribers can update extended fields or related records.
    [IntegrationEvent(false, false)]
    local procedure OnAssignCertificationTier(var BatchQualityRecord: Record BatchQualityRecord; Tier: Enum PremiumCertificationTier)
    begin
    end;
}
