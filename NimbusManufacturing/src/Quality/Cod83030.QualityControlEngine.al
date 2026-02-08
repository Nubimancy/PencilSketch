namespace Nubimancy.Manufacturing.Quality;

using Nubimancy.Manufacturing.Enums;

codeunit 83030 "Quality Control Engine"
{
    Access = Public;

    procedure EvaluateMeasurement(CheckpointCode: Code[20]; MeasurementValue: Decimal): Enum "Quality Result"
    var
        QualityCheckpoint: Record "Quality Checkpoint";
        Result: Enum "Quality Result";
        CheckpointNotExistErr: Label 'Quality Checkpoint %1 does not exist.', Comment = '%1 = Checkpoint Code';
        ErrorInfo: ErrorInfo;
    begin
        if not QualityCheckpoint.Get(CheckpointCode) then begin
            ErrorInfo.Title := 'Quality Checkpoint Not Found';
            ErrorInfo.Message := StrSubstNo(CheckpointNotExistErr, CheckpointCode);
            ErrorInfo.AddAction('Open Quality Checkpoint List', Codeunit::"Quality Control Engine", 'OpenCheckpointList');
            Error(ErrorInfo);
        end;

        // Evaluate based on thresholds
        if (QualityCheckpoint."Fail Threshold" <> 0) and (MeasurementValue >= QualityCheckpoint."Fail Threshold") then
            exit(Result::Failed);

        if (QualityCheckpoint."Pass Threshold" <> 0) and (MeasurementValue >= QualityCheckpoint."Pass Threshold") then
            exit(Result::Passed);

        // If between thresholds or no thresholds set, consider it pending review
        exit(Result::Pending);
    end;

    procedure AllCheckpointsPassed(ProductionOrderNo: Code[20]): Boolean
    var
        QualityCheckpoint: Record "Quality Checkpoint";
        QualityMeasurement: Record "Quality Measurement";
        QualityResult: Enum "Quality Result";
    begin
        // Check all mandatory checkpoints have passing measurements
        QualityCheckpoint.SetRange(Mandatory, true);
        QualityCheckpoint.SetLoadFields(Code);
        if QualityCheckpoint.FindSet() then
            repeat
                QualityMeasurement.SetRange("Production Order No.", ProductionOrderNo);
                QualityMeasurement.SetRange("Checkpoint Code", QualityCheckpoint.Code);
                QualityMeasurement.SetRange("Quality Result", QualityResult::Passed);
                if QualityMeasurement.IsEmpty() then
                    exit(false);
            until QualityCheckpoint.Next() = 0;

        // Also check that no failed measurements exist
        QualityMeasurement.Reset();
        QualityMeasurement.SetRange("Production Order No.", ProductionOrderNo);
        QualityMeasurement.SetRange("Quality Result", QualityResult::Failed);
        if not QualityMeasurement.IsEmpty() then
            exit(false);

        exit(true);
    end;

    procedure CreateIncident(ProductionOrderNo: Code[20]; CheckpointCode: Code[20]; Description: Text[250]; Severity: Integer)
    var
        QualityIncident: Record "Quality Incident";
    begin
        QualityIncident.Init();
        QualityIncident."Production Order No." := ProductionOrderNo;
        QualityIncident."Checkpoint Code" := CheckpointCode;
        QualityIncident."Incident Date" := Today();
        QualityIncident.Description := Description;
        QualityIncident.Severity := Severity;
        QualityIncident.Resolved := false;
        QualityIncident.Insert(true);
    end;
}
