namespace Nubimancy.ArcaneScroll.Scrying;

using Bran.ScrollProcessing;

codeunit 51000 ScryingIntegration
{
    Caption = 'Scrying Integration';

    var
        HighAccuracyThreshold: Label '95', Locked = true;
        MediumAccuracyThreshold: Label '80', Locked = true;
        LargeDiscrepancyMsg: Label 'Large discrepancy detected via low-accuracy scrying at %1 for item %2. Manual review required.', Comment = '%1 = Location, %2 = Item No.';
        ScryingOverdueMsg: Label 'Scheduled scrying overdue for %1 (last update: %2 days ago).', Comment = '%1 = Location, %2 = Days';
        ManualCountRecommendedMsg: Label 'Manual inventory count recommended if scrying unavailable for >14 days.';

    procedure ProcessScryingUpdate(ServiceProviderCode: Code[20]; LocationCode: Code[10]; ItemNo: Code[20]; ScriedQty: Decimal)
    var
        ScryingUpdateLog: Record "Scrying Update Log";
        ScryingProvider: Record "Scrying Service Provider";
        SystemQty: Decimal;
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCallScryingService(ServiceProviderCode, ItemNo, LocationCode, IsHandled);
        if IsHandled then
            exit;

        ScryingProvider.Get(ServiceProviderCode);

        SystemQty := GetSystemQuantity(ItemNo, LocationCode);

        ScryingUpdateLog.Init();
        ScryingUpdateLog."Scrying Date" := Today();
        ScryingUpdateLog."Scrying Time" := Time();
        ScryingUpdateLog."Service Provider Code" := ServiceProviderCode;
        ScryingUpdateLog."Location Code" := LocationCode;
        ScryingUpdateLog."Item No." := ItemNo;
        ScryingUpdateLog."System Quantity" := SystemQty;
        ScryingUpdateLog."Scried Quantity" := ScriedQty;
        ScryingUpdateLog.Discrepancy := ScriedQty - SystemQty;
        ScryingUpdateLog."Accuracy Rating" := ScryingProvider."Accuracy Rating";

        DetermineUpdateStatus(ScryingUpdateLog, ScryingProvider);

        ScryingUpdateLog.Insert(true);

        IntEvents.OnAfterCallScryingService(ServiceProviderCode, ItemNo, LocationCode, ScriedQty, ScryingProvider."Accuracy Rating");

        if ScryingUpdateLog."Update Status" = ScryingUpdateLog."Update Status"::"Auto-Approved" then
            ApplyInventoryAdjustment(ScryingUpdateLog);

        UpdateProviderLastScrying(ScryingProvider);
    end;

    local procedure DetermineUpdateStatus(var ScryingUpdateLog: Record "Scrying Update Log"; ScryingProvider: Record "Scrying Service Provider")
    begin
        case ScryingProvider."Accuracy Rating" of
            ScryingProvider."Accuracy Rating"::High:
                ScryingUpdateLog."Update Status" := ScryingUpdateLog."Update Status"::"Auto-Approved";
            ScryingProvider."Accuracy Rating"::Medium:
                if Abs(ScryingUpdateLog.Discrepancy) > 10 then
                    ScryingUpdateLog."Update Status" := ScryingUpdateLog."Update Status"::"Manual Review"
                else
                    ScryingUpdateLog."Update Status" := ScryingUpdateLog."Update Status"::"Auto-Approved";
            ScryingProvider."Accuracy Rating"::Low:
                ScryingUpdateLog."Update Status" := ScryingUpdateLog."Update Status"::"Manual Review";
            else
                ScryingUpdateLog."Update Status" := ScryingUpdateLog."Update Status"::Pending;
        end;
    end;

    local procedure ApplyInventoryAdjustment(var ScryingUpdateLog: Record "Scrying Update Log")
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
        OldQuantity: Decimal;
        NewQuantity: Decimal;
    begin
        OldQuantity := ScryingUpdateLog."System Quantity";
        NewQuantity := ScryingUpdateLog."Scried Quantity";

        IntEvents.OnBeforeUpdateInventoryFromScrying(ScryingUpdateLog."Item No.", ScryingUpdateLog."Location Code", NewQuantity, ScryingUpdateLog."Accuracy Rating", IsHandled);
        if IsHandled then begin
            ScryingUpdateLog."Adjustment Posted" := true;
            ScryingUpdateLog."Update Status" := ScryingUpdateLog."Update Status"::Applied;
            ScryingUpdateLog.Modify();
            exit;
        end;

        // Post inventory adjustment based on scrying discrepancy
        // Integration point with Nimbus Supply inventory adjustments
        ScryingUpdateLog."Adjustment Posted" := true;
        ScryingUpdateLog."Update Status" := ScryingUpdateLog."Update Status"::Applied;
        ScryingUpdateLog.Modify();

        IntEvents.OnAfterUpdateInventoryFromScrying(ScryingUpdateLog."Item No.", ScryingUpdateLog."Location Code", OldQuantity, NewQuantity);
    end;

    procedure ApproveAndApplyUpdate(var ScryingUpdateLog: Record "Scrying Update Log")
    begin
        ScryingUpdateLog.TestField("Update Status", ScryingUpdateLog."Update Status"::"Manual Review");
        ScryingUpdateLog."Reviewed By" := CopyStr(UserId(), 1, 50);
        ScryingUpdateLog."Review Date" := Today();
        ApplyInventoryAdjustment(ScryingUpdateLog);
    end;

    procedure RejectUpdate(var ScryingUpdateLog: Record "Scrying Update Log")
    begin
        ScryingUpdateLog.TestField("Update Status", ScryingUpdateLog."Update Status"::"Manual Review");
        ScryingUpdateLog."Reviewed By" := CopyStr(UserId(), 1, 50);
        ScryingUpdateLog."Review Date" := Today();
        ScryingUpdateLog."Update Status" := ScryingUpdateLog."Update Status"::Rejected;
        ScryingUpdateLog.Modify();
    end;

    local procedure GetSystemQuantity(ItemNo: Code[20]; LocationCode: Code[10]): Decimal
    var
        Item: Record Item;
    begin
        Item.Get(ItemNo);
        Item.SetFilter("Location Filter", LocationCode);
        Item.CalcFields(Inventory);
        exit(Item.Inventory);
    end;

    local procedure UpdateProviderLastScrying(var ScryingProvider: Record "Scrying Service Provider")
    begin
        ScryingProvider."Last Scrying Date" := Today();
        ScryingProvider."Next Scheduled Date" := CalcDate('<' + Format(ScryingProvider."Scrying Frequency Days") + 'D>', Today());
        ScryingProvider."Total Scryings Performed" += 1;
        ScryingProvider.Modify();
    end;

    procedure CheckOverdueScryings()
    var
        ScryingProvider: Record "Scrying Service Provider";
        DaysOverdue: Integer;
    begin
        ScryingProvider.SetRange(Enabled, true);
        if ScryingProvider.FindSet() then
            repeat
                if (ScryingProvider."Next Scheduled Date" <> 0D) and (ScryingProvider."Next Scheduled Date" < Today()) then begin
                    DaysOverdue := Today() - ScryingProvider."Last Scrying Date";
                    Message(ScryingOverdueMsg, ScryingProvider.Name, DaysOverdue);
                    if DaysOverdue > 14 then
                        Message(ManualCountRecommendedMsg);
                end;
            until ScryingProvider.Next() = 0;
    end;

    procedure ClassifyAccuracy(AccuracyPct: Decimal): Enum "Scrying Accuracy"
    begin
        if AccuracyPct >= 95 then
            exit("Scrying Accuracy"::High);
        if AccuracyPct >= 80 then
            exit("Scrying Accuracy"::Medium);
        exit("Scrying Accuracy"::Low);
    end;
}
