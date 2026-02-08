namespace Nubimancy.Manufacturing.Retail;

using Nubimancy.Manufacturing;

codeunit 83060 RetailInventoryManager
{
    /// <summary>
    /// Analyzes demand for a given location by comparing current stock levels against reorder points.
    /// </summary>
    procedure AnalyzeDemand(LocationCode: Code[10])
    var
        IntEvents: Codeunit IntegrationEvents;
        RetailProfile: Record "Retail Location Profile";
        Item: Record Item;
        ItemLedgerEntry: Record "Item Ledger Entry";
        StockLevel: Decimal;
        BelowReorder: Boolean;
        ProfileNotExistErr: Label 'Retail Location Profile %1 does not exist.', Comment = '%1 = Location Code';
        ItemBelowReorderMsg: Label 'Item %1 (%2) at location %3 is below reorder point. Stock: %4, Reorder Point: %5.', Comment = '%1 = Item No., %2 = Description, %3 = Location Code, %4 = Stock Level, %5 = Reorder Point';
        ErrorInfo: ErrorInfo;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeAnalyzeDemand(LocationCode, IsHandled);
        if IsHandled then
            exit;

        if not RetailProfile.Get(LocationCode) then begin
            ErrorInfo.Title := 'Retail Location Profile Not Found';
            ErrorInfo.Message := StrSubstNo(ProfileNotExistErr, LocationCode);
            ErrorInfo.AddAction('Open Retail Location Profile List', Codeunit::"Retail Inventory Manager", 'OpenProfileList');
            ErrorInfo.AddAction('Open Setup', Codeunit::"Retail Inventory Manager", 'OpenRetailSetup');
            Error(ErrorInfo);
        end;

        Item.SetFilter("Location Filter", LocationCode);
        Item.SetLoadFields(Inventory, Description);
        Item.SetAutoCalcFields(Inventory);
        if Item.FindSet() then
            repeat
                Item.CalcFields(Inventory);
                StockLevel := Item.Inventory;
                BelowReorder := StockLevel < RetailProfile."Reorder Point";
                if BelowReorder then
                    Message(ItemBelowReorderMsg,
                        Item."No.", Item.Description, LocationCode, StockLevel, RetailProfile."Reorder Point");
            until Item.Next() = 0;

        IntEvents.OnAfterAnalyzeDemand(LocationCode);
    end;

    /// <summary>
    /// Suggests transfer orders from locations with excess stock to locations below their reorder point.
    /// </summary>
    procedure SuggestTransfers()
    var
        IntEvents: Codeunit IntegrationEvents;
        SourceProfile: Record "Retail Location Profile";
        TargetProfile: Record "Retail Location Profile";
        Item: Record Item;
        SourceStock: Decimal;
        TargetStock: Decimal;
        SuggestionsFound: Boolean;
        IsHandled: Boolean;
        SuggestTransferMsg: Label 'Suggest transfer of Item %1 from %2 (Stock: %3) to %4 (Stock: %5).', Comment = '%1 = Item No., %2 = Source Location, %3 = Source Stock, %4 = Target Location, %5 = Target Stock';
        NoSuggestionsMsg: Label 'No transfer suggestions found. All locations are adequately stocked.';
    begin
        SuggestionsFound := false;

        // TODO: Refactor nested loops for performance (3-level nesting with complex field usage)
        TargetProfile.SetRange(Active, true);
        if TargetProfile.FindSet() then
            repeat
                Item.Reset();
                Item.SetFilter("Location Filter", TargetProfile."Location Code");
                if Item.FindSet() then
                    repeat
                        Item.CalcFields(Inventory);
                        TargetStock := Item.Inventory;
                        if TargetStock < TargetProfile."Reorder Point" then begin
                            // Find a source location with excess stock
                            SourceProfile.SetRange(Active, true);
                            SourceProfile.SetFilter("Location Code", '<>%1', TargetProfile."Location Code");
                            if SourceProfile.FindSet() then
                                repeat
                                    SourceStock := GetStockLevel(SourceProfile."Location Code", Item."No.");
                                    if SourceStock > (SourceProfile."Reorder Point" + SourceProfile."Safety Stock") then begin
                                        IsHandled := false;
                                        IntEvents.OnBeforeSuggestTransfer(TargetProfile."Location Code", Item."No.", TargetStock, IsHandled);
                                        if not IsHandled then begin
                                            Message(SuggestTransferMsg,
                                                Item."No.", SourceProfile."Location Code", SourceStock,
                                                TargetProfile."Location Code", TargetStock);
                                            SuggestionsFound := true;
                                            IntEvents.OnAfterSuggestTransfer(TargetProfile."Location Code", Item."No.", TargetStock, SourceProfile."Location Code");
                                        end;
                                    end;
                                until SourceProfile.Next() = 0;
                        end;
                    until Item.Next() = 0;
            until TargetProfile.Next() = 0;

        if not SuggestionsFound then
            Message(NoSuggestionsMsg);
    end;

    /// <summary>
    /// Returns the current stock level for a specific item at a specific location.
    /// </summary>
    procedure GetStockLevel(LocationCode: Code[10]; ItemNo: Code[20]): Decimal
    var
        Item: Record Item;
    begin
        Item.SetLoadFields(Inventory);
        Item.SetAutoCalcFields(Inventory);
        if not Item.Get(ItemNo) then
            exit(0);

        Item.SetFilter("Location Filter", LocationCode);
        Item.CalcFields(Inventory);
        exit(Item.Inventory);
    end;

    /// <summary>
    /// Returns whether the stock level for a specific item at a location is below the reorder point.
    /// </summary>
    procedure IsBelowReorderPoint(LocationCode: Code[10]; ItemNo: Code[20]): Boolean
    var
        RetailProfile: Record "Retail Location Profile";
        StockLevel: Decimal;
    begin
        RetailProfile.SetLoadFields("Reorder Point");
        if not RetailProfile.Get(LocationCode) then
            exit(false);

        StockLevel := GetStockLevel(LocationCode, ItemNo);
        exit(StockLevel < RetailProfile."Reorder Point");
    end;
}
