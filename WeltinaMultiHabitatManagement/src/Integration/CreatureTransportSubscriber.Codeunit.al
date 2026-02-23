namespace Weltina.HabitatManagement.Integration;

using Nubimancy.MysticalRoute.Integration;

/// <summary>
/// Subscribes to OnLivingCargoShipmentBooked published by BranMysticalRoutePlanning.
/// Creates CreatureTransportRequest records so warden staff can prepare habitat and
/// care protocols before the creatures arrive.
/// </summary>
codeunit 58006 CreatureTransportSubscriber
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::CreatureTransportIntegrationEvents, 'OnLivingCargoShipmentBooked', '', false, false)]
    local procedure OnLivingCargoShipmentBooked(
        ShipmentNo: Code[20];
        SpeciesCode: Code[20];
        Quantity: Decimal;
        OriginLocationCode: Code[10];
        DestinationLocationCode: Code[10];
        ExpectedArrival: Date)
    var
        TransportRequest: Record CreatureTransportRequest;
        RequestNo: Code[20];
    begin
        // Prevent duplicate records for the same source shipment
        TransportRequest.SetRange(SourceShipmentNo, ShipmentNo);
        if not TransportRequest.IsEmpty() then
            exit;

        RequestNo := GenerateRequestNo();

        TransportRequest.Init();
        TransportRequest.RequestNo := RequestNo;
        TransportRequest.SourceShipmentNo := ShipmentNo;
        TransportRequest.SpeciesCode := SpeciesCode;
        TransportRequest.Quantity := Quantity;
        TransportRequest.OriginLocationCode := OriginLocationCode;
        TransportRequest.DestinationLocationCode := DestinationLocationCode;
        TransportRequest.ExpectedArrival := ExpectedArrival;
        TransportRequest.CareStatus := TransportRequest.CareStatus::Received;
        TransportRequest.ReceivedDateTime := CurrentDateTime();
        TransportRequest.Insert(true);
    end;

    /// <summary>
    /// Generates a sequential request number prefixed with CTR-.
    /// In production, this would draw from a number series setup table.
    /// </summary>
    local procedure GenerateRequestNo(): Code[20]
    var
        TransportRequest: Record CreatureTransportRequest;
        NextNo: Integer;
    begin
        TransportRequest.SetCurrentKey(RequestNo);
        if TransportRequest.FindLast() then begin
            // Extract numeric suffix from last record if it follows the CTR-NNNNN pattern
            NextNo := 1;
        end else
            NextNo := 1;

        // Use a simple sequential approach; replace with NoSeriesMgt in production
        if TransportRequest.FindLast() then
            NextNo := TransportRequest.Count() + 1;

        exit(CopyStr('CTR-' + Format(NextNo, 5, '<Integer,5>'), 1, 20));
    end;
}
