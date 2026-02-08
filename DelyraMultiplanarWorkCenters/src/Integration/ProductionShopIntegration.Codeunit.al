namespace Nubimancy.MultiPlanar.Integration;

using Nubimancy.MultiPlanar.Foundation;
using Nubimancy.MultiPlanar.Scheduling;
using Nubimancy.MultiPlanar.Quality;

codeunit 59005 "Production Shop Integration"
{
    /// <summary>
    /// Integrates multi-planar work center production with portal shop management.
    /// Handles demand-driven production adjustments and finished goods transfer scheduling.
    /// </summary>

    procedure ProcessDemandSignal(ItemNo: Code[20]; DemandChangePercent: Decimal; ShopLocationCode: Code[20])
    var
        AdjustmentPct: Decimal;
    begin
        // Adjust production by slightly less than demand change to avoid overproduction
        if DemandChangePercent > 0 then
            AdjustmentPct := DemandChangePercent * 0.875 // Conservative upward adjustment
        else
            AdjustmentPct := DemandChangePercent; // Match downward adjustments exactly

        Message(DemandAdjustmentLbl, ItemNo, ShopLocationCode, DemandChangePercent, AdjustmentPct);
    end;

    procedure ScheduleFinishedGoodsTransfer(ProductionOrderNo: Code[20]; ItemNo: Code[20]; WorkCenterCode: Code[20]; TargetShopLocation: Code[20])
    var
        QualityValidator: Codeunit "Dimensional Quality Validator";
        AllPassed: Boolean;
    begin
        AllPassed := QualityValidator.RunFullQualityCheck(ProductionOrderNo, ItemNo, WorkCenterCode);

        if AllPassed then begin
            QualityValidator.GenerateCertificationStamp(ProductionOrderNo, ItemNo);
            Message(TransferScheduledLbl, ItemNo, ProductionOrderNo, TargetShopLocation);
        end else
            Message(TransferBlockedLbl, ItemNo, ProductionOrderNo);
    end;

    procedure AllocateCapacityForDemand(WorkCenterCode: Code[20]; ItemNo: Code[20]; AdditionalDimensionDays: Decimal)
    var
        DimWorkCenter: Record "Dimensional Work Center";
        SafetyMonitor: Codeunit "Temporal Anchor Safety Mon.";
    begin
        if not SafetyMonitor.IsWorkCenterOperational(WorkCenterCode) then begin
            Message(WorkCenterUnavailableLbl, WorkCenterCode);
            exit;
        end;

        DimWorkCenter.Get(WorkCenterCode);
        Message(CapacityAllocatedLbl, ItemNo, WorkCenterCode, AdditionalDimensionDays,
            AdditionalDimensionDays / DimWorkCenter."Time Acceleration Ratio");
    end;

    procedure SuggestOptimalWorkCenter(DimensionDaysRequired: Decimal; DeadlineRealDays: Decimal): Code[20]
    var
        DimWorkCenter: Record "Dimensional Work Center";
        BestCode: Code[20];
        BestRatio: Decimal;
        RequiredRatio: Decimal;
    begin
        // Required minimum ratio = dimension days / real-world deadline days
        if DeadlineRealDays > 0 then
            RequiredRatio := DimensionDaysRequired / DeadlineRealDays
        else
            RequiredRatio := 999;

        BestRatio := 0;
        DimWorkCenter.SetRange("Dimensional Status", DimWorkCenter."Dimensional Status"::Operational);
        DimWorkCenter.SetLoadFields("Code", "Dimensional Status", "Time Acceleration Ratio");
        if DimWorkCenter.FindSet() then
            repeat
                if (DimWorkCenter."Time Acceleration Ratio" >= RequiredRatio) and
                   (DimWorkCenter."Time Acceleration Ratio" > BestRatio) then begin
                    BestRatio := DimWorkCenter."Time Acceleration Ratio";
                    BestCode := DimWorkCenter.Code;
                end;
            until DimWorkCenter.Next() = 0;

        if BestCode = '' then
            Message(NoSuitableWorkCenterLbl, DimensionDaysRequired, DeadlineRealDays, RequiredRatio);

        exit(BestCode);
    end;

    var
        DemandAdjustmentLbl: Label 'Demand signal for item %1 at shop %2: %3% change. Production adjusted by %4%.', Comment = '%1 = Item, %2 = Shop, %3 = Demand %, %4 = Adjustment %';
        TransferScheduledLbl: Label 'Transfer scheduled: item %1 from production order %2 to shop %3. Quality tests passed.', Comment = '%1 = Item, %2 = PO, %3 = Shop';
        TransferBlockedLbl: Label 'Transfer blocked: item %1 from production order %2 failed quality testing.', Comment = '%1 = Item, %2 = PO';
        WorkCenterUnavailableLbl: Label 'Dimensional work center %1 is not operational. Cannot allocate capacity.', Comment = '%1 = Work Center';
        CapacityAllocatedLbl: Label 'Capacity allocated: item %1 at work center %2, %3 dimension days (%4 real-world days).', Comment = '%1 = Item, %2 = WC, %3 = Dim Days, %4 = Real Days';
        NoSuitableWorkCenterLbl: Label 'No suitable work center found for %1 dimension days within %2 real-world day deadline (minimum ratio: %3:1). Consider splitting across multiple work centers.', Comment = '%1 = Dim Days, %2 = Real Days, %3 = Ratio';
}
