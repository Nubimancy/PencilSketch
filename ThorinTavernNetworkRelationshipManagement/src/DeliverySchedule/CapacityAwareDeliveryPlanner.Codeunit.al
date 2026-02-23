namespace Nubimancy.TavernNetwork.DeliverySchedule;

using Nubimancy.TavernNetwork.TavernProfile;
using Nubimancy.TavernNetwork.Foundation;

/// <summary>
/// Evaluates delivery quantities against a tavern's storage capacity and flags
/// split-delivery suggestions when a scheduled delivery would exceed available space.
/// Works alongside DeliveryOrderGenerator — call CheckCapacityAndSuggestSplit before
/// or after order generation to produce capacity warnings for dispatch review.
/// </summary>
codeunit 63007 CapacityAwareDeliveryPlanner
{
    /// <summary>
    /// Evaluates all open ForwardDeliveryOrders for a given tavern and checks whether
    /// the estimated barrel quantity exceeds the tavern's registered storage capacity.
    /// Returns TRUE if any order exceeds capacity and populates SplitSuggestion with details.
    /// </summary>
    procedure CheckCapacityForTavern(TavernNo: Code[20]; var SplitSuggestion: Text[1024]): Boolean
    var
        FwdOrder: Record ForwardDeliveryOrder;
        StorageCapacity: Decimal;
        ExceedsCapacity: Boolean;
    begin
        StorageCapacity := GetStorageCapacity(TavernNo);

        if StorageCapacity <= 0 then
            exit(false); // No capacity defined — skip check

        ExceedsCapacity := false;
        SplitSuggestion := '';

        FwdOrder.SetRange(TavernNo., TavernNo);
        FwdOrder.SetRange(Status, FwdOrder.Status::Open);
        if FwdOrder.FindSet() then
            repeat
                if FwdOrder.EstimatedBarrels > StorageCapacity then begin
                    ExceedsCapacity := true;
                    SplitSuggestion := BuildSplitSuggestionText(FwdOrder, StorageCapacity);
                end;
            until FwdOrder.Next() = 0;

        exit(ExceedsCapacity);
    end;

    /// <summary>
    /// Evaluates a single ForwardDeliveryOrder against the tavern's storage capacity.
    /// Returns TRUE if the estimated quantity exceeds available storage.
    /// </summary>
    procedure CheckOrderExceedsCapacity(var FwdOrder: Record ForwardDeliveryOrder): Boolean
    var
        StorageCapacity: Decimal;
    begin
        StorageCapacity := GetStorageCapacity(FwdOrder.TavernNo.);
        if StorageCapacity <= 0 then
            exit(false);
        exit(FwdOrder.EstimatedBarrels > StorageCapacity);
    end;

    /// <summary>
    /// Calculates a suggested first-delivery quantity capped at the tavern's storage capacity,
    /// and the remainder that would form the second delivery of a split.
    /// Returns FALSE if no split is needed (order fits within capacity).
    /// </summary>
    procedure CalcSplitQuantities(var FwdOrder: Record ForwardDeliveryOrder; var FirstDeliveryQty: Decimal; var SecondDeliveryQty: Decimal): Boolean
    var
        StorageCapacity: Decimal;
    begin
        StorageCapacity := GetStorageCapacity(FwdOrder.TavernNo.);

        if (StorageCapacity <= 0) or (FwdOrder.EstimatedBarrels <= StorageCapacity) then begin
            FirstDeliveryQty := FwdOrder.EstimatedBarrels;
            SecondDeliveryQty := 0;
            exit(false);
        end;

        FirstDeliveryQty := StorageCapacity;
        SecondDeliveryQty := FwdOrder.EstimatedBarrels - StorageCapacity;
        exit(true);
    end;

    /// <summary>
    /// Validates a TavernDeliverySchedule's estimated barrels per delivery against
    /// the tavern's storage capacity. Used when saving a schedule to warn the planner
    /// immediately if the recurring quantity will exceed capacity at every run.
    /// </summary>
    procedure ValidateScheduleCapacity(var Schedule: Record TavernDeliverySchedule)
    var
        StorageCapacity: Decimal;
    begin
        if Schedule.TavernNo. = '' then
            exit;

        StorageCapacity := GetStorageCapacity(Schedule.TavernNo.);
        if StorageCapacity <= 0 then
            exit;

        if Schedule.EstimatedBarrelsPerDelivery > StorageCapacity then
            Message(
                ScheduleExceedsCapacityMsg,
                Schedule.TavernNo.,
                Schedule.EstimatedBarrelsPerDelivery,
                StorageCapacity);
    end;

    /// <summary>
    /// Returns the storage capacity in barrels for a given tavern (Customer No.).
    /// Reads PTEStorageCapacityBarrels from the Customer-TavernProfile table extension.
    /// Returns 0 if the customer does not exist or no capacity is set.
    /// </summary>
    procedure GetStorageCapacity(TavernNo: Code[20]): Decimal
    var
        Customer: Record Customer;
    begin
        if TavernNo = '' then
            exit(0);
        if not Customer.Get(TavernNo) then
            exit(0);
        exit(Customer.PTEStorageCapacityBarrels);
    end;

    local procedure BuildSplitSuggestionText(FwdOrder: Record ForwardDeliveryOrder; StorageCapacity: Decimal): Text[1024]
    var
        FirstQty: Decimal;
        SecondQty: Decimal;
    begin
        FirstQty := StorageCapacity;
        SecondQty := FwdOrder.EstimatedBarrels - StorageCapacity;
        exit(
            CopyStr(
                StrSubstNo(
                    SplitSuggestionTxt,
                    FwdOrder.OrderNo.,
                    FwdOrder.TavernNo.,
                    FwdOrder.EstimatedBarrels,
                    StorageCapacity,
                    FirstQty,
                    SecondQty),
                1, 1024));
    end;

    var
        SplitSuggestionTxt: Label 'Order %1 for tavern %2 has %3 barrels estimated, exceeding storage capacity of %4 barrels. Suggest split: first delivery %5 barrels (fills capacity), second delivery %6 barrels (after partial clearance).', Comment = '%1 = Order No., %2 = Tavern No., %3 = Estimated Barrels, %4 = Storage Capacity, %5 = First Qty, %6 = Second Qty';
        ScheduleExceedsCapacityMsg: Label 'Warning: Tavern %1 has a scheduled quantity of %2 barrels per delivery, which exceeds its registered storage capacity of %3 barrels. Consider setting up a split delivery schedule.', Comment = '%1 = Tavern No., %2 = Estimated Barrels, %3 = Storage Capacity';
}
