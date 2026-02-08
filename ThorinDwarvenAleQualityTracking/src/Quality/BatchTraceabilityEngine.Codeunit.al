namespace Nubimancy.AleQuality.Quality;

using Thorin.AleQuality;

/// Traces batch quality issues back through the distribution chain.
/// Follows Item Ledger Entry chain from tavern delivery back to brewery seal,
/// identifying quality degradation points across multi-leg routes.
codeunit 62062 BatchTraceabilityEngine
{
    /// Returns all quality records for a given batch, ordered by checkpoint sequence.
    procedure GetBatchQualityChain(BatchNo: Code[20]; var TempBatchQualityRecord: Record "Batch Quality Record" temporary)
    var
        BatchQualityRecord: Record "Batch Quality Record";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeGetBatchQualityChain(BatchNo, IsHandled);
        if IsHandled then
            exit;

        TempBatchQualityRecord.Reset();
        TempBatchQualityRecord.DeleteAll();

        BatchQualityRecord.SetRange("Batch No.", BatchNo);
        BatchQualityRecord.SetCurrentKey("Batch No.", "Checkpoint Code");
        if BatchQualityRecord.FindSet() then
            repeat
                TempBatchQualityRecord.TransferFields(BatchQualityRecord);
                TempBatchQualityRecord.Insert();
            until BatchQualityRecord.Next() = 0;

        IntEvents.OnAfterGetBatchQualityChain(BatchNo, TempBatchQualityRecord);
    end;

    /// Identifies the checkpoint where the greatest quality drop occurred for a batch.
    procedure FindDegradationPoint(BatchNo: Code[20]; var DegradationCheckpoint: Code[20]; var DegradationPct: Decimal)
    var
        BatchQualityRecord: Record "Batch Quality Record";
        PreviousPurity: Decimal;
        MaxDrop: Decimal;
    begin
        DegradationCheckpoint := '';
        DegradationPct := 0;
        MaxDrop := 0;
        PreviousPurity := 100;

        BatchQualityRecord.SetRange("Batch No.", BatchNo);
        BatchQualityRecord.SetCurrentKey("Batch No.", "Checkpoint Code");
        BatchQualityRecord.SetLoadFields("Purity Score", "Checkpoint Code");
        if BatchQualityRecord.FindSet() then
            repeat
                if (PreviousPurity - BatchQualityRecord."Purity Score") > MaxDrop then begin
                    MaxDrop := PreviousPurity - BatchQualityRecord."Purity Score";
                    DegradationCheckpoint := BatchQualityRecord."Checkpoint Code";
                    DegradationPct := MaxDrop;
                end;
                PreviousPurity := BatchQualityRecord."Purity Score";
            until BatchQualityRecord.Next() = 0;
    end;

    /// Creates a quality incident from a batch quality record when quality falls below standard.
    procedure CreateIncidentFromBatchRecord(BatchQualityRecord: Record "Batch Quality Record")
    var
        QualityIncident: Record "Quality Incident";
        IntEvents: Codeunit IntegrationEvents;
        TempBatchQualityRecord: Record "Batch Quality Record";
        IsHandled: Boolean;
    begin
        TempBatchQualityRecord := BatchQualityRecord;
        IntEvents.OnBeforeCreateIncidentFromBatch(TempBatchQualityRecord, IsHandled);
        if IsHandled then
            exit;

        QualityIncident.Init();
        QualityIncident."No." := GetNextIncidentNo();
        QualityIncident.Description := StrSubstNo(BatchQualityIssueLbl, BatchQualityRecord."Batch No.", BatchQualityRecord."Checkpoint Code");
        QualityIncident."Incident Date" := BatchQualityRecord."Measurement Date";
        QualityIncident."Batch No." := BatchQualityRecord."Batch No.";
        QualityIncident."Item No." := BatchQualityRecord."Item No.";
        QualityIncident."Vendor No." := BatchQualityRecord."Vendor No.";
        QualityIncident."Detected At Checkpoint" := BatchQualityRecord."Checkpoint Code";
        QualityIncident."Location Code" := BatchQualityRecord."Location Code";
        QualityIncident."Quality Grade at Detection" := BatchQualityRecord."Quality Grade";
        QualityIncident.Status := QualityIncident.Status::Open;
        QualityIncident.Insert(true);

        TempBatchQualityRecord := BatchQualityRecord;
        IntEvents.OnAfterCreateIncidentFromBatch(QualityIncident, TempBatchQualityRecord);
    end;

    local procedure GetNextIncidentNo(): Code[20]
    var
        QualityIncident: Record "Quality Incident";
    begin
        QualityIncident.SetCurrentKey("No.");
        if QualityIncident.FindLast() then
            exit(IncStr(QualityIncident."No."));
        exit('QI-00001');
    end;

    var
        BatchQualityIssueLbl: Label 'Batch %1 quality issue at checkpoint %2', Comment = '%1 = Batch No., %2 = Checkpoint Code';
}
