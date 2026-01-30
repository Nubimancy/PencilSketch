namespace Nubimancy.PortalShop.Integration;

using Nubimancy.PortalShop.Gateway;

codeunit 61005 "Portal Shop Events"
{
    Caption = 'Portal Shop Events';

    [IntegrationEvent(false, false)]
    procedure OnBeforePortalTransferCreated(OriginLocationCode: Code[10]; DestinationLocationCode: Code[10]; ItemNo: Code[20]; Qty: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnAfterPortalTransferCompleted(TransferOrderNo: Code[20]; OriginLocationCode: Code[10]; DestinationLocationCode: Code[10]; ItemNo: Code[20]; Qty: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnGatewayStatusChanged(GatewayCode: Code[20]; OldStatus: Enum "Gateway Status"; NewStatus: Enum "Gateway Status")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnDemandAnalysisCompleted(LocationCode: Code[10]; ItemCategoryCode: Code[20]; DemandTrendPct: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnRebalanceRecommended(LocationCode: Code[10]; ItemCategoryCode: Code[20]; RecommendedQtyAdjustment: Decimal)
    begin
    end;
}
