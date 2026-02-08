namespace Nubimancy.Manufacturing.Production;

using Nubimancy.Manufacturing;

codeunit 83020 WorkCenterScheduler
{
    /// <summary>
    /// Checks if a work center is available for production on a specific date.
    /// </summary>
    /// <param name="WorkCenterNo">The work center number to check.</param>
    /// <param name="ProductionDate">The date to check availability for.</param>
    /// <returns>True if the work center is available, false otherwise.</returns>
    procedure IsWorkCenterAvailable(WorkCenterNo: Code[20]; ProductionDate: Date): Boolean
    var
        WorkCenter: Record "Work Center";
    begin
        if not WorkCenter.Get(WorkCenterNo) then
            exit(false);

        // Check if work center is operational
        if WorkCenter."Work Center Status" <> WorkCenter."Work Center Status"::Operational then
            exit(false);

        // Check if production date is before next maintenance
        if (WorkCenter."Next Maintenance Date" <> 0D) and (ProductionDate >= WorkCenter."Next Maintenance Date") then
            exit(false);

        exit(true);
    end;

    /// <summary>
    /// Calculates the load percentage for a work center within a date range.
    /// </summary>
    /// <param name="WorkCenterNo">The work center number to calculate load for.</param>
    /// <param name="StartDate">The start date of the period.</param>
    /// <param name="EndDate">The end date of the period.</param>
    /// <returns>The load percentage for the work center (0-100+).</returns>
    procedure GetWorkCenterLoad(WorkCenterNo: Code[20]; StartDate: Date; EndDate: Date): Decimal
    var
        IntEvents: Codeunit IntegrationEvents;
        WorkCenter: Record "Work Center";
        ProdOrderRoutingLine: Record "Prod. Order Routing Line";
        TotalCapacity: Decimal;
        ScheduledLoad: Decimal;
        LoadPercentage: Decimal;
        TotalLoad: Decimal;
        DayCount: Integer;
        IsHandled: Boolean;
    begin
        TotalLoad := 0;
        IntEvents.OnBeforeCalculateWorkCenterLoad(WorkCenterNo, StartDate, EndDate, TotalLoad, IsHandled);
        if IsHandled then
            exit(TotalLoad);

        if not WorkCenter.Get(WorkCenterNo) then
            exit(0);

        if (StartDate = 0D) or (EndDate = 0D) or (EndDate < StartDate) then
            exit(0);

        DayCount := EndDate - StartDate + 1;

        // Calculate total available capacity (in minutes)
        // Using Capacity field which is typically in hours per day
        TotalCapacity := WorkCenter.Capacity * DayCount * 60;

        if TotalCapacity = 0 then
            exit(0);

        // Calculate scheduled load from production order routing lines
        ProdOrderRoutingLine.SetRange(Type, ProdOrderRoutingLine.Type::"Work Center");
        ProdOrderRoutingLine.SetRange("No.", WorkCenterNo);
        ProdOrderRoutingLine.SetFilter("Starting Date", '%1..%2', StartDate, EndDate);
        ProdOrderRoutingLine.SetLoadFields("Run Time");
        if ProdOrderRoutingLine.FindSet() then
            repeat
                ScheduledLoad += ProdOrderRoutingLine."Run Time";
            until ProdOrderRoutingLine.Next() = 0;

        // Calculate load percentage
        LoadPercentage := (ScheduledLoad / TotalCapacity) * 100;
        TotalLoad := LoadPercentage;

        IntEvents.OnAfterCalculateWorkCenterLoad(WorkCenterNo, StartDate, EndDate, TotalLoad);

        exit(LoadPercentage);
    end;

    /// <summary>
    /// Schedules a maintenance check for a work center and updates its status if maintenance is due.
    /// </summary>
    /// <param name="WorkCenterNo">The work center number to schedule maintenance for.</param>
    procedure ScheduleMaintenanceCheck(WorkCenterNo: Code[20])
    var
        WorkCenter: Record "Work Center";
    begin
        if not WorkCenter.Get(WorkCenterNo) then
            exit;

        // If next maintenance date is today or in the past, update status to Maintenance
        if (WorkCenter."Next Maintenance Date" <> 0D) and (WorkCenter."Next Maintenance Date" <= Today) then begin
            WorkCenter."Work Center Status" := WorkCenter."Work Center Status"::Maintenance;
            WorkCenter.Modify(true);
        end;
    end;
}
