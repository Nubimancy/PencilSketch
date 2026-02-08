namespace Nubimancy.Supply.Orders;

using Nubimancy.Supply.Route;
using Nubimancy.Supply.Logistics;

/// <summary>
/// Manages transfer order operations including route assignment, delivery calculation, and shipment creation.
/// </summary>
codeunit 81040 TransferOrderManager
{
    /// <summary>
    /// Assigns a route to a transfer order and updates related fields.
    /// </summary>
    /// <param name="TransferHeader">The transfer header record to update.</param>
    /// <param name="RouteCode">The route code to assign.</param>
    procedure AssignRoute(var TransferHeader: Record "Transfer Header"; RouteCode: Code[20])
    var
        RouteHeader: Record "Route Header";
        RouteNotExistErr: Label 'Route %1 does not exist.', Comment = '%1 = Route Code';
        RouteNotActiveErr: Label 'Route %1 is not active.', Comment = '%1 = Route Code';
        ErrorInfo: ErrorInfo;
    begin
        if RouteCode = '' then
            exit;

        RouteHeader.SetLoadFields(Active);
        if not RouteHeader.Get(RouteCode) then begin
            ErrorInfo.Title := 'Route Not Found';
            ErrorInfo.Message := StrSubstNo(RouteNotExistErr, RouteCode);
            ErrorInfo.AddAction('Open Route List', Codeunit::"Transfer Order Manager", 'OpenRouteList');
            Error(ErrorInfo);
        end;

        if not RouteHeader.Active then begin
            ErrorInfo.Title := 'Route Not Active';
            ErrorInfo.Message := StrSubstNo(RouteNotActiveErr, RouteCode);
            ErrorInfo.AddAction('Edit Route', Codeunit::"Transfer Order Manager", 'EditRoute');
            ErrorInfo.AddAction('Change Status', Codeunit::"Transfer Order Manager", 'ActivateRoute');
            Error(ErrorInfo);
        end;

        TransferHeader.Validate("Route Code", RouteCode);
        TransferHeader.Validate("Difficulty Rating", RouteHeader."Difficulty Level");

        CalculateEstimatedDelivery(TransferHeader);

        TransferHeader.Modify(true);
    end;

    /// <summary>
    /// Calculates the estimated delivery date based on shipment date and route transit time.
    /// </summary>
    /// <param name="TransferHeader">The transfer header record to update.</param>
    procedure CalculateEstimatedDelivery(var TransferHeader: Record "Transfer Header")
    var
        RouteHeader: Record "Route Header";
        TransitDays: Integer;
    begin
        if TransferHeader."Route Code" = '' then
            exit;

        if not RouteHeader.Get(TransferHeader."Route Code") then
            exit;

        RouteHeader.SetLoadFields("Estimated Transit Time (Hours)");
        // Convert transit hours to days (rounded up)
        if RouteHeader."Estimated Transit Time (Hours)" > 0 then
            TransitDays := Round(RouteHeader."Estimated Transit Time (Hours)" / 24, 1, '>')
        else
            TransitDays := 1; // Default to 1 day if no transit time specified

        // Calculate delivery date from shipment date
        if TransferHeader."Shipment Date" <> 0D then
            TransferHeader."Estimated Delivery Date" := CalcDate(StrSubstNo('<%1D>', TransitDays), TransferHeader."Shipment Date")
        else
            TransferHeader."Estimated Delivery Date" := CalcDate(StrSubstNo('<%1D>', TransitDays), WorkDate());
    end;

    /// <summary>
    /// Creates a shipment header from a transfer order.
    /// </summary>
    /// <param name="TransferNo">The transfer order number.</param>
    /// <returns>The created shipment number.</returns>
    procedure CreateShipmentFromTransfer(TransferNo: Code[20]): Code[20]
    var
        TransferHeader: Record "Transfer Header";
        ShipmentHeader: Record "Shipment Header";
        IntEvents: Codeunit IntegrationEvents;
        NoSeriesManagement: Codeunit NoSeriesManagement;
        TransferNotExistErr: Label 'Transfer Order %1 does not exist.', Comment = '%1 = Transfer No.';
        ShipmentAlreadyExistsErr: Label 'Transfer Order %1 already has a shipment created: %2', Comment = '%1 = Transfer No., %2 = Shipment No.';
        ErrorInfo: ErrorInfo;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCreateShipmentFromTransfer(TransferNo, IsHandled);
        if IsHandled then
            exit('');

        if not TransferHeader.Get(TransferNo) then begin
            ErrorInfo.Title := 'Transfer Order Not Found';
            ErrorInfo.Message := StrSubstNo(TransferNotExistErr, TransferNo);
            ErrorInfo.AddAction('Open Transfer Order List', Codeunit::"Transfer Order Manager", 'OpenTransferOrderList');
            Error(ErrorInfo);
        end;

        if TransferHeader."Shipment No." <> '' then begin
            ErrorInfo.Title := 'Shipment Already Exists';
            ErrorInfo.Message := StrSubstNo(ShipmentAlreadyExistsErr, TransferNo, TransferHeader."Shipment No.");
            ErrorInfo.AddAction('View Shipment', Codeunit::"Transfer Order Manager", 'ViewShipment');
            Error(ErrorInfo);
        end;

        // Create new shipment header
        ShipmentHeader.Init();
        // Generate shipment number - using simple counter for demo (would use NoSeries in production)
        ShipmentHeader."No." := GenerateShipmentNo();
        ShipmentHeader.Description := StrSubstNo('Shipment for Transfer %1', TransferNo);
        ShipmentHeader."Route Code" := TransferHeader."Route Code";
        ShipmentHeader."Origin Location Code" := TransferHeader."Transfer-from Code";
        ShipmentHeader."Destination Location Code" := TransferHeader."Transfer-to Code";
        ShipmentHeader."Planned Shipment Date" := TransferHeader."Shipment Date";
        ShipmentHeader."Expected Delivery Date" := TransferHeader."Estimated Delivery Date";
        ShipmentHeader."Shipment Status" := ShipmentHeader."Shipment Status"::Planned;
        ShipmentHeader.Insert(true);

        // Update transfer header with shipment reference
        TransferHeader."Shipment No." := ShipmentHeader."No.";
        TransferHeader.Modify(true);

        IntEvents.OnAfterCreateShipmentFromTransfer(ShipmentHeader, TransferHeader);

        exit(ShipmentHeader."No.");
    end;

    local procedure GenerateShipmentNo(): Code[20]
    var
        ShipmentHeader: Record "Shipment Header";
        ShipmentNo: Integer;
    begin
        // Simple number generation - in production, this would use Number Series
        ShipmentHeader.SetLoadFields("No.");
        if ShipmentHeader.FindLast() then begin
            if Evaluate(ShipmentNo, CopyStr(ShipmentHeader."No.", 5)) then
                ShipmentNo += 1
            else
                ShipmentNo := 1;
        end else
            ShipmentNo := 1;

        exit(StrSubstNo('SHIP%1', Format(ShipmentNo, 0, '<Integer,6><Filler Character,0>')));
    end;
}
