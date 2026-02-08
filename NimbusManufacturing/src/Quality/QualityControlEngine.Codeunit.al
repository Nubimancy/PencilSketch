namespace Nubimancy.Manufacturing.Quality;

using Nubimancy.Manufacturing.Enums;
using Nubimancy.Manufacturing;

codeunit 83030 QualityControlEngine
{
    Access = Public;

    procedure EvaluateMeasurement(CheckpointCode: Code[20]; MeasurementValue: Decimal): Enum "Quality Result"
    var
        IntEvents: Codeunit IntegrationEvents;
        QualityCheckpoint: Record "Quality Checkpoint";
        Result: Enum "Quality Result";
        CheckpointNotExistErr: Label 'Quality Checkpoint %1 does not exist.', Comment = '%1 = Checkpoint Code';
        ErrorInfo: ErrorInfo;
        IsHandled: Boolean;
    begin
        Result := Result::Pending;
        IntEvents.OnBeforeEvaluateMeasurement(CheckpointCode, MeasurementValue, Result, IsHandled);
        if IsHandled then
            exit(Result);

        if not QualityCheckpoint.Get(CheckpointCode) then begin
            ErrorInfo.Title := 'Quality Checkpoint Not Found';
            ErrorInfo.Message := StrSubstNo(CheckpointNotExistErr, CheckpointCode);
            ErrorInfo.AddAction('Open Quality Checkpoint List', Codeunit::"Quality Control Engine", 'OpenCheckpointList');
            Error(ErrorInfo);
        end;

        // Evaluate based on thresholds
        if (QualityCheckpoint."Fail Threshold" <> 0) and (MeasurementValue >= QualityCheckpoint."Fail Threshold") then
            Result := Result::Failed
        else if (QualityCheckpoint."Pass Threshold" <> 0) and (MeasurementValue >= QualityCheckpoint."Pass Threshold") then
            Result := Result::Passed
        else
            // If between thresholds or no thresholds set, consider it pending review
            Result := Result::Pending;

        IntEvents.OnAfterEvaluateMeasurement(CheckpointCode, MeasurementValue, Result);

        exit(Result);
    end;

    procedure AllCheckpointsPassed(ProductionOrderNo: Code[20]): Boolean
    var
        IntEvents: Codeunit IntegrationEvents;
        QualityCheckpoint: Record "Quality Checkpoint";
        QualityMeasurement: Record "Quality Measurement";
        QualityResult: Enum "Quality Result";
        AllPassed: Boolean;
        IsHandled: Boolean;
    begin
        AllPassed := true;
        IntEvents.OnBeforeAllCheckpointsPassed(ProductionOrderNo, AllPassed, IsHandled);
        if IsHandled then
            exit(AllPassed);

        // Check all mandatory checkpoints have passing measurements
        QualityCheckpoint.SetRange(Mandatory, true);
        QualityCheckpoint.SetLoadFields(Code);
        if QualityCheckpoint.FindSet() then
            repeat
                QualityMeasurement.SetRange("Production Order No.", ProductionOrderNo);
                QualityMeasurement.SetRange("Checkpoint Code", QualityCheckpoint.Code);
                QualityMeasurement.SetRange("Quality Result", QualityResult::Passed);
                if QualityMeasurement.IsEmpty() then begin
                    AllPassed := false;
                    IntEvents.OnAfterAllCheckpointsPassed(ProductionOrderNo, AllPassed);
                    exit(false);
                end;
            until QualityCheckpoint.Next() = 0;

        // Also check that no failed measurements exist
        QualityMeasurement.Reset();
        QualityMeasurement.SetRange("Production Order No.", ProductionOrderNo);
        QualityMeasurement.SetRange("Quality Result", QualityResult::Failed);
        if not QualityMeasurement.IsEmpty() then begin
            AllPassed := false;
            IntEvents.OnAfterAllCheckpointsPassed(ProductionOrderNo, AllPassed);
            exit(false);
        end;

        IntEvents.OnAfterAllCheckpointsPassed(ProductionOrderNo, AllPassed);
        exit(true);
    end;

    procedure CreateIncident(ProductionOrderNo: Code[20]; CheckpointCode: Code[20]; Description: Text[250]; Severity: Integer)
    var
        IntEvents: Codeunit IntegrationEvents;
        QualityIncident: Record "Quality Incident";
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCreateIncident(ProductionOrderNo, CheckpointCode, Description, IsHandled);
        if IsHandled then
            exit;

        QualityIncident.Init();
        QualityIncident."Production Order No." := ProductionOrderNo;
        QualityIncident."Checkpoint Code" := CheckpointCode;
        QualityIncident."Incident Date" := Today();
        QualityIncident.Description := Description;
        QualityIncident.Severity := Severity;
        QualityIncident.Resolved := false;
        QualityIncident.Insert(true);

        IntEvents.OnAfterCreateIncident(QualityIncident);
    end;
}
