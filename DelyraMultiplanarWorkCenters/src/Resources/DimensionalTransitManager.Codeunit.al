namespace Nubimancy.MultiPlanar.Resources;

using Nubimancy.MultiPlanar.Foundation;
using Delyra.MultiplanarWork;

codeunit 59002 DimensionalTransitManager
{
    /// <summary>
    /// Processes and logs cross-dimensional movements of materials, staff, and equipment.
    /// </summary>

    procedure LogMaterialTransit(WorkCenterCode: Code[20]; ItemNo: Code[20]; Quantity: Decimal; Direction: Enum "Transit Direction"; StabilityRating: Enum "Stability Rating"; ProductionOrderNo: Code[20])
    var
        TransitLog: Record "Dimensional Transit Log";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeLogMaterialTransit(ItemNo, WorkCenterCode, Direction, Quantity, IsHandled);
        if IsHandled then
            exit;

        TransitLog.Init();
        TransitLog."Dimensional Work Center" := WorkCenterCode;
        TransitLog."Transit Direction" := Direction;
        TransitLog."Transit Type" := TransitLog."Transit Type"::Material;
        TransitLog."Item No." := ItemNo;
        TransitLog.Quantity := Quantity;
        TransitLog."Real World Transit DateTime" := CurrentDateTime();
        TransitLog."Production Order No." := ProductionOrderNo;
        TransitLog."Stability Rating at Transit" := StabilityRating;
        TransitLog.Insert(true);

        CheckVolatileMaterial(ItemNo, StabilityRating, Direction);

        IntEvents.OnAfterLogMaterialTransit(ItemNo, WorkCenterCode, Direction, Quantity);
    end;

    procedure LogStaffTransit(WorkCenterCode: Code[20]; ResourceNo: Code[20]; Direction: Enum "Transit Direction")
    var
        TransitLog: Record "Dimensional Transit Log";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeLogStaffTransit(ResourceNo, WorkCenterCode, Direction, IsHandled);
        if IsHandled then
            exit;

        TransitLog.Init();
        TransitLog."Dimensional Work Center" := WorkCenterCode;
        TransitLog."Transit Direction" := Direction;
        TransitLog."Transit Type" := TransitLog."Transit Type"::Staff;
        TransitLog."Resource No." := ResourceNo;
        TransitLog.Quantity := 1;
        TransitLog."Real World Transit DateTime" := CurrentDateTime();
        TransitLog.Insert(true);

        IntEvents.OnAfterLogStaffTransit(ResourceNo, WorkCenterCode, Direction);
    end;

    procedure LogEquipmentTransit(WorkCenterCode: Code[20]; ResourceNo: Code[20]; Direction: Enum "Transit Direction")
    var
        TransitLog: Record "Dimensional Transit Log";
    begin
        TransitLog.Init();
        TransitLog."Dimensional Work Center" := WorkCenterCode;
        TransitLog."Transit Direction" := Direction;
        TransitLog."Transit Type" := TransitLog."Transit Type"::Equipment;
        TransitLog."Resource No." := ResourceNo;
        TransitLog.Quantity := 1;
        TransitLog."Real World Transit DateTime" := CurrentDateTime();
        TransitLog.Insert(true);
    end;

    local procedure CheckVolatileMaterial(ItemNo: Code[20]; StabilityRating: Enum "Stability Rating"; Direction: Enum "Transit Direction")
    var
        StabilityRatingEnum: Enum "Stability Rating";
    begin
        if (StabilityRating = StabilityRatingEnum::Volatile) or (StabilityRating = StabilityRatingEnum::Unstable) then
            if Direction = Direction::"To Workshop" then
                Message(VolatileMaterialWarningLbl, ItemNo, StabilityRating);
    end;

    procedure GetMaterialLocationInDimension(ItemNo: Code[20]; WorkCenterCode: Code[20]): Decimal
    var
        TransitLog: Record "Dimensional Transit Log";
        QtyIn: Decimal;
        QtyOut: Decimal;
    begin
        TransitLog.SetRange("Item No.", ItemNo);
        TransitLog.SetRange("Dimensional Work Center", WorkCenterCode);
        TransitLog.SetRange("Transit Type", TransitLog."Transit Type"::Material);

        TransitLog.SetRange("Transit Direction", TransitLog."Transit Direction"::"To Workshop");
        if TransitLog.FindSet() then
            repeat
                QtyIn += TransitLog.Quantity;
            until TransitLog.Next() = 0;

        TransitLog.SetRange("Transit Direction", TransitLog."Transit Direction"::"From Workshop");
        if TransitLog.FindSet() then
            repeat
                QtyOut += TransitLog.Quantity;
            until TransitLog.Next() = 0;

        exit(QtyIn - QtyOut);
    end;

    var
        VolatileMaterialWarningLbl: Label 'Material %1 rated %2. Recommend mixing in real-world workshop, not pocket dimension. Special handling required.', Comment = '%1 = Item No., %2 = Stability Rating';
}
