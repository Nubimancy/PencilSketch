namespace Nubimancy.PortalShop.Gateway;

codeunit 61000 "Gateway Status Monitor"
{
    Caption = 'Gateway Status Monitor';

    procedure CheckGatewayHealth(GatewayCode: Code[20]): Boolean
    var
        PortalGateway: Record "Portal Gateway";
    begin
        if not PortalGateway.Get(GatewayCode) then
            exit(false);

        exit(PortalGateway.Status = PortalGateway.Status::Operational);
    end;

    procedure IsGatewayOperational(GatewayCode: Code[20]): Boolean
    var
        PortalGateway: Record "Portal Gateway";
    begin
        if not PortalGateway.Get(GatewayCode) then
            exit(false);

        exit(PortalGateway.Status = PortalGateway.Status::Operational);
    end;

    procedure SetGatewayStatus(GatewayCode: Code[20]; NewStatus: Enum "Gateway Status")
    var
        PortalGateway: Record "Portal Gateway";
    begin
        PortalGateway.Get(GatewayCode);
        PortalGateway.Validate(Status, NewStatus);
        PortalGateway.Modify(true);
    end;

    procedure TriggerEmergencyProtocol(GatewayCode: Code[20])
    var
        PortalGateway: Record "Portal Gateway";
        ErrorInfo: ErrorInfo;
    begin
        if not PortalGateway.Get(GatewayCode) then begin
            ErrorInfo.Title := 'Gateway Not Found';
            ErrorInfo.Message := StrSubstNo(GatewayNotFoundErr, GatewayCode);
            ErrorInfo.AddAction('Open Gateway List', Codeunit::"Gateway Status Monitor", 'OpenGatewayList');
            Error(ErrorInfo);
        end;

        PortalGateway.Validate(Status, PortalGateway.Status::Emergency);
        PortalGateway.Modify(true);

        RerouteActiveTransfers(GatewayCode);
    end;

    procedure HasAvailableCapacity(GatewayCode: Code[20]): Boolean
    var
        PortalGateway: Record "Portal Gateway";
    begin
        if not PortalGateway.Get(GatewayCode) then
            exit(false);

        if PortalGateway."Max Transfers Per Hour" = 0 then
            exit(true);

        exit(PortalGateway."Current Hour Transfers" < PortalGateway."Max Transfers Per Hour");
    end;

    procedure IncrementTransferCount(GatewayCode: Code[20])
    var
        PortalGateway: Record "Portal Gateway";
    begin
        PortalGateway.Get(GatewayCode);
        PortalGateway."Current Hour Transfers" += 1;
        PortalGateway."Total Transfers" += 1;
        PortalGateway.Modify();
    end;

    procedure CheckMaintenanceDue(): Boolean
    var
        PortalGateway: Record "Portal Gateway";
        MaintenanceDue: Boolean;
    begin
        MaintenanceDue := false;
        PortalGateway.SetFilter("Next Maintenance Date", '<=%1', Today());
        PortalGateway.SetFilter(Status, '%1', PortalGateway.Status::Operational);
        if PortalGateway.FindSet() then
            MaintenanceDue := true;
        exit(MaintenanceDue);
    end;

    local procedure RerouteActiveTransfers(GatewayCode: Code[20])
    begin
        // Phase 3 implements full rerouting logic with PortalTransferOrder
    end;

    var
        GatewayNotFoundErr: Label 'Portal Gateway %1 not found.', Comment = '%1 = Gateway Code';
}
