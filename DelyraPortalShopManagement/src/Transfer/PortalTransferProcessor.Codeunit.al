namespace Nubimancy.PortalShop.Transfer;

using Nubimancy.PortalShop.Gateway;
using Delyra.PortalShop;

codeunit 61002 PortalTransferProcessor
{
    Caption = 'Portal Transfer Processor';

    procedure CreateTransferOrder(OriginLocation: Code[10]; DestinationLocation: Code[10]; ItemNo: Code[20]; Qty: Decimal; CustomerNo: Code[20]): Code[20]
    var
        PortalTransferOrder: Record "Portal Transfer Order";
        PortalGateway: Record "Portal Gateway";
        GatewayMonitor: Codeunit "Gateway Status Monitor";
        IntEvents: Codeunit IntegrationEvents;
        NewNo: Code[20];
        ErrorInfo: ErrorInfo;
        IsHandled: Boolean;
    begin
        NewNo := GetNextTransferNo();

        IntEvents.OnBeforeCreateTransfer(OriginLocation, DestinationLocation, '', IsHandled);
        if IsHandled then
            exit(NewNo);

        PortalTransferOrder.Init();
        PortalTransferOrder."No." := NewNo;
        PortalTransferOrder."Origin Location Code" := OriginLocation;
        PortalTransferOrder."Destination Location Code" := DestinationLocation;
        PortalTransferOrder."Item No." := ItemNo;
        PortalTransferOrder.Quantity := Qty;
        PortalTransferOrder."Customer No." := CustomerNo;
        PortalTransferOrder."Requested Date" := Today();
        PortalTransferOrder.Status := Enum::"Portal Transfer Status"::Requested;

        // Resolve gateway codes from locations
        PortalGateway.SetRange("Location Code", OriginLocation);
        PortalGateway.SetLoadFields(Code);
        if PortalGateway.FindFirst() then begin
            PortalTransferOrder."Origin Gateway Code" := PortalGateway.Code;
            if not GatewayMonitor.IsGatewayOperational(PortalGateway.Code) then begin
                ErrorInfo.Title := 'Gateway Not Operational';
                ErrorInfo.Message := StrSubstNo(GatewayNotOperationalErr, PortalGateway.Code, OriginLocation);
                ErrorInfo.AddAction('Open Gateway Status Monitor', Codeunit::"Portal Transfer Processor", 'OpenGatewayMonitor');
                ErrorInfo.AddAction('View Gateway Details', Codeunit::"Portal Transfer Processor", 'ViewGateway');
                Error(ErrorInfo);
            end;
        end;

        PortalGateway.SetRange("Location Code", DestinationLocation);
        PortalGateway.SetLoadFields(Code);
        if PortalGateway.FindFirst() then
            PortalTransferOrder."Destination Gateway Code" := PortalGateway.Code;

        PortalTransferOrder."Transfer Cost" := CalculateTransferCost(PortalTransferOrder);
        PortalTransferOrder.Insert(true);

        IntEvents.OnAfterCreateTransfer(NewNo, OriginLocation, DestinationLocation);

        exit(NewNo);
    end;

    procedure ScheduleTransfer(TransferNo: Code[20]; ScheduledDate: Date; ScheduledTime: Time)
    var
        PortalTransferOrder: Record "Portal Transfer Order";
        GatewayMonitor: Codeunit "Gateway Status Monitor";
        ErrorInfo: ErrorInfo;
    begin
        PortalTransferOrder.Get(TransferNo);

        if not GatewayMonitor.HasAvailableCapacity(PortalTransferOrder."Origin Gateway Code") then begin
            ErrorInfo.Title := 'Gateway At Capacity';
            ErrorInfo.Message := StrSubstNo(GatewayAtCapacityErr, PortalTransferOrder."Origin Gateway Code");
            ErrorInfo.AddAction('View Gateway Schedule', Codeunit::"Portal Transfer Processor", 'ViewGatewaySchedule');
            Error(ErrorInfo);
        end;

        PortalTransferOrder."Scheduled Date" := ScheduledDate;
        PortalTransferOrder."Scheduled Time" := ScheduledTime;
        PortalTransferOrder.Status := Enum::"Portal Transfer Status"::Scheduled;
        PortalTransferOrder.Modify(true);

        GatewayMonitor.IncrementTransferCount(PortalTransferOrder."Origin Gateway Code");
    end;

    procedure ExecuteTransfer(TransferNo: Code[20])
    var
        PortalTransferOrder: Record "Portal Transfer Order";
        GatewayMonitor: Codeunit "Gateway Status Monitor";
        ErrorInfo: ErrorInfo;
    begin
        PortalTransferOrder.Get(TransferNo);

        if not GatewayMonitor.IsGatewayOperational(PortalTransferOrder."Origin Gateway Code") then begin
            PortalTransferOrder.Status := Enum::"Portal Transfer Status"::Failed;
            PortalTransferOrder.Modify(true);
            ErrorInfo.Title := 'Gateway Offline';
            ErrorInfo.Message := StrSubstNo(GatewayOfflineTransferFailedErr, PortalTransferOrder."Origin Gateway Code");
            ErrorInfo.AddAction('View Gateway Details', Codeunit::"Portal Transfer Processor", 'ViewGateway');
            ErrorInfo.AddAction('Change Status', Codeunit::"Portal Transfer Processor", 'ChangeGatewayStatus');
            Error(ErrorInfo);
        end;

        PortalTransferOrder.Status := Enum::"Portal Transfer Status"::"In Transit";
        PortalTransferOrder.Modify(true);
    end;

    procedure CompleteTransfer(TransferNo: Code[20])
    var
        PortalTransferOrder: Record "Portal Transfer Order";
    begin
        PortalTransferOrder.Get(TransferNo);
        PortalTransferOrder.Status := Enum::"Portal Transfer Status"::Completed;
        PortalTransferOrder."Completed Date" := Today();
        PortalTransferOrder.Modify(true);
    end;

    procedure CalculateTransferCost(PortalTransferOrder: Record "Portal Transfer Order"): Decimal
    var
        OriginGateway: Record "Portal Gateway";
        Cost: Decimal;
    begin
        if not OriginGateway.Get(PortalTransferOrder."Origin Gateway Code") then
            exit(0);

        Cost := OriginGateway."Base Transfer Cost";

        if PortalTransferOrder."Is Emergency" then
            Cost := Cost * OriginGateway."Emergency Cost Multiplier";

        exit(Cost);
    end;

    local procedure GetNextTransferNo(): Code[20]
    var
        PortalTransferOrder: Record "Portal Transfer Order";
        LastNo: Integer;
    begin
        PortalTransferOrder.SetCurrentKey("No.");
        if PortalTransferOrder.FindLast() then
            Evaluate(LastNo, CopyStr(PortalTransferOrder."No.", 4))
        else
            LastNo := 0;

        exit(StrSubstNo('PT-%1', Format(LastNo + 1, 0, '<Integer,6><Filler Character,0>')));
    end;

    var
        GatewayNotOperationalErr: Label 'Portal Gateway %1 at location %2 is not operational. Transfer cannot be created.', Comment = '%1 = Gateway Code, %2 = Location Code';
        GatewayAtCapacityErr: Label 'Portal Gateway %1 is at capacity. Please schedule for a later time slot.', Comment = '%1 = Gateway Code';
        GatewayOfflineTransferFailedErr: Label 'Portal Gateway %1 is offline. Transfer has been marked as failed.', Comment = '%1 = Gateway Code';
}
