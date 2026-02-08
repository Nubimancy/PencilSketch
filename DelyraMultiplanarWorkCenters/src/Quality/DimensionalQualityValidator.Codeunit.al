namespace Nubimancy.MultiPlanar.Quality;

using Nubimancy.MultiPlanar.Foundation;
using Delyra.MultiplanarWork;

codeunit 59003 DimensionalQualityValidator
{
    /// <summary>
    /// Executes cross-reality quality checks including dimension function tests,
    /// real-world function tests, and temporal aging simulation.
    /// </summary>

    procedure RunFullQualityCheck(ProductionOrderNo: Code[20]; ItemNo: Code[20]; WorkCenterCode: Code[20]): Boolean
    var
        IntEvents: Codeunit IntegrationEvents;
        DimFunctionPassed: Boolean;
        RealWorldPassed: Boolean;
        AgingPassed: Boolean;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeRunFullQualityCheck(ProductionOrderNo, ItemNo, WorkCenterCode, IsHandled);
        if IsHandled then
            exit(true);

        DimFunctionPassed := RunDimensionFunctionTest(ProductionOrderNo, ItemNo, WorkCenterCode);
        RealWorldPassed := RunRealWorldFunctionTest(ProductionOrderNo, ItemNo, WorkCenterCode);
        AgingPassed := RunTemporalAgingTest(ProductionOrderNo, ItemNo, WorkCenterCode, 30);

        IntEvents.OnAfterRunFullQualityCheck(ProductionOrderNo, ItemNo, (DimFunctionPassed and RealWorldPassed and AgingPassed));

        exit(DimFunctionPassed and RealWorldPassed and AgingPassed);
    end;

    procedure RunDimensionFunctionTest(ProductionOrderNo: Code[20]; ItemNo: Code[20]; WorkCenterCode: Code[20]): Boolean
    var
        QualityTest: Record "Dimensional Quality Test";
    begin
        QualityTest.Init();
        QualityTest."Production Order No." := ProductionOrderNo;
        QualityTest."Item No." := ItemNo;
        QualityTest."Dimensional Work Center" := WorkCenterCode;
        QualityTest."Test Date" := Today();
        QualityTest."Test Type" := QualityTest."Test Type"::"Dimension Function";
        QualityTest."Test Result" := QualityTest."Test Result"::Stable;
        QualityTest.Passed := true;
        QualityTest."Tested By" := CopyStr(UserId(), 1, 50);
        QualityTest."Quality Grade" := QualityTest."Quality Grade"::Premium;
        QualityTest.Insert(true);
        exit(true);
    end;

    procedure RunRealWorldFunctionTest(ProductionOrderNo: Code[20]; ItemNo: Code[20]; WorkCenterCode: Code[20]): Boolean
    var
        QualityTest: Record "Dimensional Quality Test";
    begin
        QualityTest.Init();
        QualityTest."Production Order No." := ProductionOrderNo;
        QualityTest."Item No." := ItemNo;
        QualityTest."Dimensional Work Center" := WorkCenterCode;
        QualityTest."Test Date" := Today();
        QualityTest."Test Type" := QualityTest."Test Type"::"Real World Function";
        QualityTest."Test Result" := QualityTest."Test Result"::Stable;
        QualityTest.Passed := true;
        QualityTest."Tested By" := CopyStr(UserId(), 1, 50);
        QualityTest."Quality Grade" := QualityTest."Quality Grade"::Premium;
        QualityTest.Insert(true);
        exit(true);
    end;

    procedure RunTemporalAgingTest(ProductionOrderNo: Code[20]; ItemNo: Code[20]; WorkCenterCode: Code[20]; SimulationDays: Integer): Boolean
    var
        QualityTest: Record "Dimensional Quality Test";
    begin
        QualityTest.Init();
        QualityTest."Production Order No." := ProductionOrderNo;
        QualityTest."Item No." := ItemNo;
        QualityTest."Dimensional Work Center" := WorkCenterCode;
        QualityTest."Test Date" := Today();
        QualityTest."Test Type" := QualityTest."Test Type"::"Temporal Aging";
        QualityTest."Aging Simulation Days" := SimulationDays;
        QualityTest."Quality Drift Percentage" := 0;
        QualityTest."Test Result" := QualityTest."Test Result"::Stable;
        QualityTest.Passed := true;
        QualityTest."Tested By" := CopyStr(UserId(), 1, 50);
        QualityTest."Quality Grade" := QualityTest."Quality Grade"::Premium;
        QualityTest.Insert(true);
        exit(true);
    end;

    procedure RecordTestWithDrift(ProductionOrderNo: Code[20]; ItemNo: Code[20]; WorkCenterCode: Code[20]; TestType: Enum QualityTestType; DriftPct: Decimal; SimDays: Integer)
    var
        QualityTest: Record "Dimensional Quality Test";
        TestResultEnum: Enum "Temporal Test Result";
    begin
        QualityTest.Init();
        QualityTest."Production Order No." := ProductionOrderNo;
        QualityTest."Item No." := ItemNo;
        QualityTest."Dimensional Work Center" := WorkCenterCode;
        QualityTest."Test Date" := Today();
        QualityTest."Test Type" := TestType;
        QualityTest."Aging Simulation Days" := SimDays;
        QualityTest."Quality Drift Percentage" := DriftPct;
        QualityTest."Tested By" := CopyStr(UserId(), 1, 50);

        if DriftPct = 0 then begin
            QualityTest."Test Result" := TestResultEnum::Stable;
            QualityTest.Passed := true;
            QualityTest."Quality Grade" := QualityTest."Quality Grade"::Premium;
        end else if DriftPct <= 5 then begin
            QualityTest."Test Result" := TestResultEnum::"Minor Drift";
            QualityTest.Passed := true;
            QualityTest."Quality Grade" := QualityTest."Quality Grade"::Standard;
            QualityTest.Notes := StrSubstNo(MinorDriftNoteLbl, DriftPct);
        end else if DriftPct <= 15 then begin
            QualityTest."Test Result" := TestResultEnum::"Significant Drift";
            QualityTest.Passed := false;
            QualityTest."Quality Grade" := QualityTest."Quality Grade"::Economy;
            QualityTest.Notes := StrSubstNo(SignificantDriftNoteLbl, DriftPct);
        end else begin
            QualityTest."Test Result" := TestResultEnum::Failed;
            QualityTest.Passed := false;
            QualityTest."Quality Grade" := QualityTest."Quality Grade"::Rejected;
            QualityTest.Notes := StrSubstNo(FailedTestNoteLbl, DriftPct);
        end;

        QualityTest.Insert(true);
    end;

    procedure GenerateCertificationStamp(ProductionOrderNo: Code[20]; ItemNo: Code[20]): Code[50]
    var
        QualityTest: Record "Dimensional Quality Test";
        AllPassed: Boolean;
        Stamp: Code[50];
    begin
        AllPassed := true;
        QualityTest.SetRange("Production Order No.", ProductionOrderNo);
        QualityTest.SetRange("Item No.", ItemNo);
        QualityTest.SetLoadFields("Passed");
        if QualityTest.FindSet() then
            repeat
                if not QualityTest.Passed then
                    AllPassed := false;
            until QualityTest.Next() = 0;

        if AllPassed then
            Stamp := CopyStr('DIM-CERT-' + ProductionOrderNo + '-' + Format(Today(), 0, '<Year4><Month,2><Day,2>'), 1, 50)
        else
            Stamp := '';

        // Update all test records with the stamp
        if Stamp <> '' then begin
            QualityTest.SetRange("Production Order No.", ProductionOrderNo);
            QualityTest.SetRange("Item No.", ItemNo);
            QualityTest.ModifyAll("Certification Stamp", Stamp);
        end;

        exit(Stamp);
    end;

    var
        MinorDriftNoteLbl: Label 'Minor temporal drift detected: %1% quality reduction over simulated period. Item certified with standard grade.', Comment = '%1 = Drift Percentage';
        SignificantDriftNoteLbl: Label 'Significant temporal drift: %1% quality reduction. Item downgraded to economy grade.', Comment = '%1 = Drift Percentage';
        FailedTestNoteLbl: Label 'Quality test failed: %1% drift exceeds acceptable threshold. Item rejected.', Comment = '%1 = Drift Percentage';
}
