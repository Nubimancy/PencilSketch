namespace Nubimancy.Supply.Logistics;

codeunit 81021 ShipmentTrackingManager
{
    procedure AddTrackingEntry(ShipmentNo: Code[20]; StatusUpdate: Text[250]; LocationCode: Code[10])
    var
        ShipmentHeader: Record "Shipment Header";
        ShipmentTrackingEntry: Record "Shipment Tracking Entry";
        IntEvents: Codeunit IntegrationEvents;
        ShipmentNotExistErr: Label 'Shipment %1 does not exist.', Comment = '%1 = Shipment No.';
        ErrorInfo: ErrorInfo;
        ShipmentStatus: Enum "Shipment Status";
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeAddTrackingEntry(ShipmentNo, ShipmentStatus, StatusUpdate, IsHandled);
        if IsHandled then
            exit;

        if not ShipmentHeader.Get(ShipmentNo) then begin
            ErrorInfo.Title := 'Shipment Not Found';
            ErrorInfo.Message := StrSubstNo(ShipmentNotExistErr, ShipmentNo);
            ErrorInfo.AddAction('Open Shipment List', Codeunit::"Shipment Tracking Manager", 'OpenShipmentList');
            Error(ErrorInfo);
        end;

        ShipmentTrackingEntry.Init();
        ShipmentTrackingEntry."Shipment No." := ShipmentNo;
        ShipmentTrackingEntry."Tracking Date" := CurrentDateTime;
        ShipmentTrackingEntry."Location Code" := LocationCode;
        ShipmentTrackingEntry."Status Update" := StatusUpdate;
        ShipmentTrackingEntry."Shipment Status" := ShipmentHeader."Shipment Status";
        ShipmentTrackingEntry.Insert(true);

        IntEvents.OnAfterAddTrackingEntry(ShipmentTrackingEntry);
    end;

    procedure UpdateShipmentStatus(var ShipmentHeader: Record "Shipment Header"; NewStatus: Enum "Shipment Status")
    var
        IntEvents: Codeunit IntegrationEvents;
        OldStatus: Enum "Shipment Status";
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeUpdateShipmentStatus(ShipmentHeader."No.", NewStatus, IsHandled);
        if IsHandled then
            exit;

        OldStatus := ShipmentHeader."Shipment Status";
        ShipmentHeader."Shipment Status" := NewStatus;
        ShipmentHeader.Modify(true);

        // Add tracking entry for status change
        AddTrackingEntry(
            ShipmentHeader."No.",
            StrSubstNo('Status changed from %1 to %2', OldStatus, NewStatus),
            ShipmentHeader."Origin Location Code"
        );

        // Update date fields based on status
        case NewStatus of
            NewStatus::"In Transit":
                if ShipmentHeader."Actual Shipment Date" = 0D then begin
                    ShipmentHeader."Actual Shipment Date" := Today;
                    ShipmentHeader.Modify(true);
                end;
            NewStatus::Delivered:
                if ShipmentHeader."Actual Delivery Date" = 0D then begin
                    ShipmentHeader."Actual Delivery Date" := Today;
                    ShipmentHeader.Modify(true);
                end;
        end;

        IntEvents.OnAfterUpdateShipmentStatus(ShipmentHeader, OldStatus);
    end;
}
