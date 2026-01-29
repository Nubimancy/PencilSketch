namespace Nubimancy.MultiPlanar.Scheduling;

using Nubimancy.MultiPlanar.Foundation;

codeunit 59001 "Temporal Schedule Calculator"
{
    /// <summary>
    /// Converts between pocket dimension time and real-world time.
    /// Example: A 5:1 ratio means 5 pocket dimension days = 1 real-world day.
    /// So 10 dimension days / 5 ratio = 2 real-world days.
    /// </summary>

    procedure CalculateRealWorldDays(DimensionDays: Decimal; AccelerationRatio: Decimal): Decimal
    begin
        if AccelerationRatio <= 0 then
            Error(InvalidRatioErr);
        exit(DimensionDays / AccelerationRatio);
    end;

    procedure CalculateDimensionDays(RealWorldDays: Decimal; AccelerationRatio: Decimal): Decimal
    begin
        if AccelerationRatio <= 0 then
            Error(InvalidRatioErr);
        exit(RealWorldDays * AccelerationRatio);
    end;

    procedure CalculateRealWorldHours(DimensionHours: Decimal; AccelerationRatio: Decimal): Decimal
    begin
        if AccelerationRatio <= 0 then
            Error(InvalidRatioErr);
        exit(DimensionHours / AccelerationRatio);
    end;

    procedure IsFeasibleWithinDeadline(DimensionDaysRequired: Decimal; AccelerationRatio: Decimal; RealWorldDeadlineHours: Decimal): Boolean
    var
        RealWorldHoursRequired: Decimal;
    begin
        RealWorldHoursRequired := (DimensionDaysRequired * 24) / AccelerationRatio;
        exit(RealWorldHoursRequired <= RealWorldDeadlineHours);
    end;

    procedure CreateTemporalSchedule(ProductionOrderNo: Code[20]; WorkCenterCode: Code[20]; DimensionDaysRequired: Decimal; StaffCode: Code[50]; IsRush: Boolean)
    var
        DimWorkCenter: Record "Dimensional Work Center";
        TempSchedule: Record "Temporal Schedule";
        SafetyMonitor: Codeunit "Temporal Anchor Safety Mon.";
        RealDays: Decimal;
    begin
        DimWorkCenter.Get(WorkCenterCode);

        if not SafetyMonitor.IsWorkCenterOperational(WorkCenterCode) then
            Error(WorkCenterNotOperationalErr, WorkCenterCode);

        RealDays := CalculateRealWorldDays(DimensionDaysRequired, DimWorkCenter."Time Acceleration Ratio");

        TempSchedule.Init();
        TempSchedule."Production Order No." := ProductionOrderNo;
        TempSchedule."Dimensional Work Center" := WorkCenterCode;
        TempSchedule."Dimension Days Required" := DimensionDaysRequired;
        TempSchedule."Real World Days Required" := RealDays;
        TempSchedule."Time Acceleration Ratio" := DimWorkCenter."Time Acceleration Ratio";
        TempSchedule."Real World Start Date" := Today();
        TempSchedule."Real World End Date" := CalcDate('<' + Format(Round(RealDays, 1, '>')) + 'D>', Today());
        TempSchedule."Assigned Staff Code" := StaffCode;
        TempSchedule."Staff Real Hours Per Day" := DimWorkCenter."Max Staff Hours Per Day";
        TempSchedule."Staff Rotation Days" := CalculateStaffRotationDays(DimensionDaysRequired, DimWorkCenter."Time Acceleration Ratio", DimWorkCenter."Max Staff Hours Per Day");
        TempSchedule."Is Rush Order" := IsRush;
        if IsRush then
            TempSchedule."Rush Premium Multiplier" := 1.5
        else
            TempSchedule."Rush Premium Multiplier" := 1;
        TempSchedule.Insert(true);
    end;

    procedure CalculateStaffRotationDays(DimensionDays: Decimal; AccelerationRatio: Decimal; MaxHoursPerDay: Decimal): Integer
    var
        TotalRealHours: Decimal;
        DaysNeeded: Integer;
    begin
        // Total real-world hours = dimension days * 24 / ratio
        TotalRealHours := (DimensionDays * 24) / AccelerationRatio;
        // Days needed = total hours / max hours per day (rounded up)
        if MaxHoursPerDay <= 0 then
            MaxHoursPerDay := 8;
        DaysNeeded := Round(TotalRealHours / MaxHoursPerDay, 1, '>');
        exit(DaysNeeded);
    end;

    procedure ValidateStaffExposure(StaffCode: Code[50]; RealWorldHours: Decimal; MaxHoursPerDay: Decimal): Boolean
    begin
        if MaxHoursPerDay <= 0 then
            MaxHoursPerDay := 8;
        if RealWorldHours > MaxHoursPerDay then begin
            Message(StaffExposureWarningLbl, StaffCode, RealWorldHours, MaxHoursPerDay);
            exit(false);
        end;
        exit(true);
    end;

    var
        InvalidRatioErr: Label 'Time acceleration ratio must be greater than zero.';
        WorkCenterNotOperationalErr: Label 'Dimensional work center %1 is not operational. Cannot create schedule.', Comment = '%1 = Work Center Code';
        StaffExposureWarningLbl: Label 'Staff %1 scheduled for %2 real-world hours exceeds the %3 hour daily limit. Health monitoring required.', Comment = '%1 = Staff Code, %2 = Hours, %3 = Max Hours';
}
