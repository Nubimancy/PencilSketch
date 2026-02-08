namespace Nubimancy.PortalShop.Inventory;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Ledger;
using Delyra.PortalShop;

codeunit 61001 Cross-LocationInv.Search
{
    Caption = 'Cross-Location Inventory Search';

    procedure SearchItemAcrossLocations(ItemNo: Code[20]; ExcludeLocationCode: Code[10]; var TempItemLedgerEntry: Record "Item Ledger Entry" temporary)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
        AvailableShops: Text;
    begin
        AvailableShops := '';
        IntEvents.OnBeforeSearchAvailableInventory(ItemNo, ExcludeLocationCode, 0, AvailableShops, IsHandled);
        if IsHandled then
            exit;

        TempItemLedgerEntry.Reset();
        TempItemLedgerEntry.DeleteAll();

        ItemLedgerEntry.SetRange("Item No.", ItemNo);
        ItemLedgerEntry.SetFilter("Location Code", '<>%1', ExcludeLocationCode);
        ItemLedgerEntry.SetFilter("Remaining Quantity", '>0');
        if ItemLedgerEntry.FindSet() then
            repeat
                TempItemLedgerEntry := ItemLedgerEntry;
                TempItemLedgerEntry.Insert();
            until ItemLedgerEntry.Next() = 0;

        IntEvents.OnAfterSearchAvailableInventory(ItemNo, ExcludeLocationCode, TempItemLedgerEntry.Count);
    end;

    procedure GetAvailableQuantityAtLocation(ItemNo: Code[20]; LocationCode: Code[10]): Decimal
    var
        Item: Record Item;
    begin
        Item.SetRange("No.", ItemNo);
        Item.SetRange("Location Filter", LocationCode);
        if Item.FindFirst() then begin
            Item.CalcFields(Inventory);
            exit(Item.Inventory);
        end;
        exit(0);
    end;

    procedure GetTotalAvailableAcrossLocations(ItemNo: Code[20]): Decimal
    var
        Item: Record Item;
    begin
        Item.SetRange("No.", ItemNo);
        if Item.FindFirst() then begin
            Item.CalcFields(Inventory);
            exit(Item.Inventory);
        end;
        exit(0);
    end;

    procedure FindBestSourceLocation(ItemNo: Code[20]; DestinationLocationCode: Code[10]; RequiredQty: Decimal): Code[10]
    var
        Item: Record Item;
        Location: Record Location;
        BestLocation: Code[10];
        BestQty: Decimal;
        CurrentQty: Decimal;
    begin
        BestQty := 0;
        BestLocation := '';

        Location.SetFilter(Code, '<>%1', DestinationLocationCode);
        Location.SetLoadFields("Code");
        if Location.FindSet() then
            repeat
                CurrentQty := GetAvailableQuantityAtLocation(ItemNo, Location.Code);
                if (CurrentQty >= RequiredQty) and (CurrentQty > BestQty) then begin
                    BestQty := CurrentQty;
                    BestLocation := Location.Code;
                end;
            until Location.Next() = 0;

        exit(BestLocation);
    end;
}
