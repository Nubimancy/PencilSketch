namespace Nubimancy.ArcaneScroll.Climate;

using Bran.ScrollProcessing;

codeunit 51002 ClimateCompatibilityEngine
{
    Caption = 'Climate Compatibility Engine';

    var
        IncompatibleErr: Label 'Item %1 requires %2 preservation, incompatible with %3 climate (zone %4).', Comment = '%1 = Item No., %2 = Preservation Type, %3 = Climate Type, %4 = Zone Code';
        SuggestAlternativeMsg: Label 'Transfer to a climate-controlled location with %1 climate override or apply special preservation.', Comment = '%1 = Required Climate';
        CompatibleMsg: Label 'Item %1 is compatible with climate zone %2. No preservation warnings.', Comment = '%1 = Item No., %2 = Zone Code';

    procedure ValidateItemClimateCompatibility(ItemNo: Code[20]; ClimateZoneCode: Code[20]): Boolean
    var
        PreservationReq: Record "Preservation Requirement";
        IntEvents: Codeunit IntegrationEvents;
        IsCompatible: Boolean;
        IsHandled: Boolean;
        IncompatibilityReason: Text;
    begin
        IsCompatible := true;
        IncompatibilityReason := '';
        IntEvents.OnBeforeValidateClimateCompatibility(ItemNo, ClimateZoneCode, IsCompatible, IsHandled);
        if IsHandled then
            exit(IsCompatible);

        PreservationReq.SetRange("Item No.", ItemNo);
        PreservationReq.SetRange("Climate Zone Code", ClimateZoneCode);
        if PreservationReq.FindFirst() then
            IsCompatible := PreservationReq."Is Compatible"
        else
            // No specific requirement found - assume compatible
            IsCompatible := true;

        if not IsCompatible then
            IncompatibilityReason := 'Preservation requirement not compatible with climate zone';

        IntEvents.OnAfterValidateClimateCompatibility(ItemNo, ClimateZoneCode, IsCompatible, IncompatibilityReason);

        exit(IsCompatible);
    end;

    procedure ValidateTransfer(ItemNo: Code[20]; ToLocationCode: Code[10])
    var
        Item: Record Item;
        ClimateZone: Record "Climate Zone";
        ClimateZoneCode: Code[20];
        ErrorInfo: ErrorInfo;
    begin
        Item.Get(ItemNo);
        ClimateZoneCode := GetLocationClimateZone(ToLocationCode);

        if ClimateZoneCode = '' then
            exit;

        if not ValidateItemClimateCompatibility(ItemNo, ClimateZoneCode) then begin
            ClimateZone.Get(ClimateZoneCode);
            ErrorInfo.Title := 'Climate Incompatibility';
            ErrorInfo.Message := StrSubstNo(IncompatibleErr,
                ItemNo,
                Item."Preservation Requirement",
                ClimateZone."Climate Type",
                ClimateZoneCode);
            ErrorInfo.AddAction('View Compatible Locations', Codeunit::"Climate Compatibility Engine", 'ViewCompatibleLocations');
            ErrorInfo.AddAction('Edit Item', Codeunit::"Climate Compatibility Engine", 'EditItem');
            Error(ErrorInfo);
        end;
    end;

    procedure GetCompatibilityMatrix(ItemNo: Code[20]; var TempPreservationReq: Record "Preservation Requirement" temporary)
    var
        PreservationReq: Record "Preservation Requirement";
    begin
        TempPreservationReq.Reset();
        TempPreservationReq.DeleteAll();

        PreservationReq.SetRange("Item No.", ItemNo);
        if PreservationReq.FindSet() then
            repeat
                TempPreservationReq := PreservationReq;
                TempPreservationReq.Insert();
            until PreservationReq.Next() = 0;
    end;

    procedure GetCompatibleLocations(ItemNo: Code[20]; var LocationBuffer: Record Location temporary)
    var
        Location: Record Location;
    begin
        LocationBuffer.Reset();
        LocationBuffer.DeleteAll();

        Location.SetLoadFields(Code);
        if Location.FindSet() then
            repeat
                if ValidateItemClimateCompatibility(ItemNo, GetLocationClimateZone(Location.Code)) then begin
                    LocationBuffer := Location;
                    LocationBuffer.Insert();
                end;
            until Location.Next() = 0;
    end;

    procedure GetDegradationRate(ItemNo: Code[20]; ClimateZoneCode: Code[20]): Decimal
    var
        PreservationReq: Record "Preservation Requirement";
        ClimateZone: Record "Climate Zone";
        BaseRate: Decimal;
    begin
        PreservationReq.SetRange("Item No.", ItemNo);
        PreservationReq.SetRange("Climate Zone Code", ClimateZoneCode);
        if PreservationReq.FindFirst() then begin
            if PreservationReq."Is Compatible" then
                BaseRate := PreservationReq."Degradation Rate Per Month"
            else
                BaseRate := PreservationReq."Incompatible Degradation Rate";
        end else
            BaseRate := 2; // Default 2% per month

        if ClimateZone.Get(ClimateZoneCode) then
            BaseRate := BaseRate * ClimateZone."Degradation Rate Modifier";

        exit(BaseRate);
    end;

    local procedure GetLocationClimateZone(LocationCode: Code[10]): Code[20]
    var
        Location: Record Location;
    begin
        if Location.Get(LocationCode) then;
        // Climate zone field added via table extension
        exit('');
    end;
}
