namespace Nubimancy.PortalShop.Integration;

using Nubimancy.PortalShop.Transfer;
using Nubimancy.PortalShop.Gateway;
using Nubimancy.PortalShop.Optimization;

codeunit 61004 "Portal Shop Integration"
{
    Caption = 'Portal Shop Integration';

    procedure CreateWorkshopToShopTransfer(WorkshopLocationCode: Code[10]; ShopLocationCode: Code[10]; ItemNo: Code[20]; Qty: Decimal; CustomerNo: Code[20]): Code[20]
    var
        TransferProcessor: Codeunit "Portal Transfer Processor";
    begin
        // Integration: Multi-planar Work Centers creates finished goods transfer to shop
        exit(TransferProcessor.CreateTransferOrder(WorkshopLocationCode, ShopLocationCode, ItemNo, Qty, CustomerNo));
    end;

    procedure CreateRefreshServiceTransfer(DropOffLocationCode: Code[10]; WorkshopLocationCode: Code[10]; ItemNo: Code[20]; Qty: Decimal; CustomerNo: Code[20]): Code[20]
    var
        TransferProcessor: Codeunit "Portal Transfer Processor";
    begin
        // Integration: Enchantment Refresh creates item-to-workshop transfer
        exit(TransferProcessor.CreateTransferOrder(DropOffLocationCode, WorkshopLocationCode, ItemNo, Qty, CustomerNo));
    end;

    procedure CreateRefreshReturnTransfer(WorkshopLocationCode: Code[10]; PickupLocationCode: Code[10]; ItemNo: Code[20]; Qty: Decimal; CustomerNo: Code[20]): Code[20]
    var
        TransferProcessor: Codeunit "Portal Transfer Processor";
    begin
        // Integration: Enchantment Refresh returns completed item to customer pickup location
        exit(TransferProcessor.CreateTransferOrder(WorkshopLocationCode, PickupLocationCode, ItemNo, Qty, CustomerNo));
    end;

    procedure GetDemandSignalForProduction(LocationCode: Code[10]; ItemCategoryCode: Code[20]): Decimal
    var
        LocationDemandProfile: Record "Location Demand Profile";
    begin
        // Integration: Feed demand data to Multi-planar Work Centers production planning
        LocationDemandProfile.SetRange("Location Code", LocationCode);
        LocationDemandProfile.SetRange("Item Category Code", ItemCategoryCode);
        LocationDemandProfile.SetCurrentKey("Location Code", "Item Category Code", "Period Start Date");
        LocationDemandProfile.SetLoadFields("Demand Trend Pct");
        if LocationDemandProfile.FindLast() then
            exit(LocationDemandProfile."Demand Trend Pct");

        exit(0);
    end;

    procedure GetAggregatedDemandSignal(ItemCategoryCode: Code[20]): Decimal
    var
        LocationDemandProfile: Record "Location Demand Profile";
        TotalTrend: Decimal;
        ProfileCount: Integer;
    begin
        // Aggregate demand trends across all locations for production planning
        LocationDemandProfile.SetRange("Item Category Code", ItemCategoryCode);
        LocationDemandProfile.SetFilter("Period End Date", '>=%1', CalcDate('<-1M>', Today()));
        if LocationDemandProfile.FindSet() then
            repeat
                TotalTrend += LocationDemandProfile."Demand Trend Pct";
                ProfileCount += 1;
            until LocationDemandProfile.Next() = 0;

        if ProfileCount = 0 then
            exit(0);

        exit(TotalTrend / ProfileCount);
    end;

    procedure IsGatewayAvailableForTransfer(OriginLocationCode: Code[10]): Boolean
    var
        PortalGateway: Record "Portal Gateway";
        GatewayMonitor: Codeunit "Gateway Status Monitor";
    begin
        PortalGateway.SetRange("Location Code", OriginLocationCode);
        PortalGateway.SetLoadFields(Code);
        if not PortalGateway.FindFirst() then
            exit(false);

        exit(GatewayMonitor.IsGatewayOperational(PortalGateway.Code) and
             GatewayMonitor.HasAvailableCapacity(PortalGateway.Code));
    end;
}
