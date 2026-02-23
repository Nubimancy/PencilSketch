namespace Nubimancy.TavernNetwork.DeliverySchedule;

using Nubimancy.TavernNetwork.TavernProfile;

/// <summary>
/// Reads active TavernDeliverySchedule records and creates ForwardDeliveryOrder records
/// within a rolling horizon window. Designed for job queue execution.
/// </summary>
codeunit 63005 DeliveryOrderGenerator
{
    /// <summary>
    /// Entry point for job queue execution. Generates forward delivery orders
    /// for all active schedules within their configured horizon.
    /// </summary>
    procedure GenerateForwardOrders()
    var
        Schedule: Record TavernDeliverySchedule;
    begin
        Schedule.SetRange(Active, true);
        if Schedule.FindSet() then
            repeat
                GenerateOrdersForSchedule(Schedule);
            until Schedule.Next() = 0;
    end;

    /// <summary>
    /// Generates forward delivery orders for a single delivery schedule up to
    /// the configured horizon in days.
    /// </summary>
    procedure GenerateOrdersForSchedule(var Schedule: Record TavernDeliverySchedule)
    var
        HorizonEndDate: Date;
        NextDate: Date;
    begin
        if not Schedule.Active then
            exit;

        if Schedule.TavernNo. = '' then
            exit;

        HorizonEndDate := CalcDate('<+' + Format(Schedule.HorizonDays) + 'D>', Today());

        if Schedule.NextScheduledDate = 0D then
            Schedule.NextScheduledDate := Today();

        // On Demand schedules do not auto-generate future orders
        if Schedule.Frequency = Schedule.Frequency::OnDemand then
            exit;

        NextDate := Schedule.NextScheduledDate;

        while NextDate <= HorizonEndDate do begin
            if not ForwardOrderExists(Schedule.ScheduleNo., NextDate) then
                CreateForwardOrder(Schedule, NextDate);
            NextDate := CalcNextDeliveryDate(NextDate, Schedule.Frequency);
            if NextDate = 0D then
                exit; // Safety guard — should not occur after OnDemand check above
        end;

        // Advance the schedule's next date to avoid re-generating already-handled past dates
        if Schedule.NextScheduledDate < Today() then begin
            Schedule.NextScheduledDate := CalcNextDeliveryDate(Today(), Schedule.Frequency);
            Schedule.Modify(true);
        end;
    end;

    /// <summary>
    /// Checks whether a forward delivery order already exists for this schedule and planned date.
    /// </summary>
    local procedure ForwardOrderExists(ScheduleNo: Code[20]; PlannedDate: Date): Boolean
    var
        FwdOrder: Record ForwardDeliveryOrder;
    begin
        FwdOrder.SetRange(ScheduleNo., ScheduleNo);
        FwdOrder.SetRange(PlannedDate, PlannedDate);
        FwdOrder.SetFilter(Status, '<>%1', FwdOrder.Status::Cancelled);
        exit(not FwdOrder.IsEmpty());
    end;

    /// <summary>
    /// Creates a single ForwardDeliveryOrder record for the given schedule and planned date.
    /// </summary>
    local procedure CreateForwardOrder(Schedule: Record TavernDeliverySchedule; PlannedDate: Date)
    var
        FwdOrder: Record ForwardDeliveryOrder;
    begin
        FwdOrder.Init();
        FwdOrder.OrderNo. := GenerateOrderNo();
        FwdOrder.ScheduleNo. := Schedule.ScheduleNo.;
        FwdOrder.TavernNo. := Schedule.TavernNo.;
        FwdOrder.PlannedDate := PlannedDate;
        FwdOrder.Status := FwdOrder.Status::Open;
        FwdOrder.RouteCode := Schedule.PreferredRouteCode;
        FwdOrder.EstimatedBarrels := Schedule.EstimatedBarrelsPerDelivery;
        FwdOrder.GeneratedOn := CurrentDateTime();
        FwdOrder.Insert(true);
    end;

    /// <summary>
    /// Calculates the next delivery date based on the current date and frequency.
    /// </summary>
    local procedure CalcNextDeliveryDate(CurrentDate: Date; Frequency: Enum DeliveryFrequency): Date
    begin
        case Frequency of
            Frequency::Weekly:
                exit(CalcDate('<+7D>', CurrentDate));
            Frequency::Biweekly:
                exit(CalcDate('<+14D>', CurrentDate));
            Frequency::Monthly:
                exit(CalcDate('<+1M>', CurrentDate));
            Frequency::Quarterly:
                exit(CalcDate('<+3M>', CurrentDate));
            Frequency::OnDemand:
                exit(0D); // On Demand schedules do not auto-generate future orders
            else
                exit(CalcDate('<+1M>', CurrentDate));
        end;
    end;

    /// <summary>
    /// Generates a unique order number for a new ForwardDeliveryOrder using a simple timestamp-based approach.
    /// In a production deployment this would use a No. Series.
    /// </summary>
    local procedure GenerateOrderNo(): Code[20]
    var
        FwdOrder: Record ForwardDeliveryOrder;
        OrderPrefix: Code[4];
        SeqNo: Integer;
    begin
        OrderPrefix := 'FDO-';
        FwdOrder.SetFilter(OrderNo., OrderPrefix + '*');
        SeqNo := FwdOrder.Count() + 1;
        exit(CopyStr(OrderPrefix + Format(SeqNo, 0, '<Integer>'), 1, 20));
    end;

}
