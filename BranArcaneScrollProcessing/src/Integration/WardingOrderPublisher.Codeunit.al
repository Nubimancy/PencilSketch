namespace Nubimancy.ArcaneScroll.Integration;

using Microsoft.Sales.Shipment;

/// <summary>
/// Fires the OnHazardousCargoShipmentConfirmed integration event whenever a
/// sales shipment is confirmed in BranArcaneScrollProcessing that carries
/// magical or hazardous cargo requiring warding.
///
/// Consumers: DelyraEnchantmentRefreshServices subscribes to this event to
/// create an InboundServiceRequest with type HazardousCargoWarding so that
/// Delyra's team can schedule and perform the warding before the shipment departs.
/// </summary>
codeunit 51006 WardingOrderPublisher
{
    ApplicationArea = 'Nubimancy-Logistics';

    /// <summary>
    /// Evaluates whether the confirmed shipment requires warding and, if so,
    /// fires OnHazardousCargoShipmentConfirmed and stamps the warding fields
    /// on the shipment header.
    /// Call this from the shipment confirmation flow whenever a shipment header
    /// is posted from a scroll order.
    /// </summary>
    procedure PublishIfWardingRequired(var SalesShipmentHeader: Record "Sales Shipment Header")
    var
        WardingRequired: Boolean;
        CargoClassification: Text[50];
        DepartureDate: Date;
    begin
        if not EvaluateWardingRequirement(SalesShipmentHeader, WardingRequired, CargoClassification) then
            exit;
        if not WardingRequired then
            exit;

        DepartureDate := SalesShipmentHeader."Shipment Date";

        OnHazardousCargoShipmentConfirmed(
            SalesShipmentHeader."No.",
            CargoClassification,
            DepartureDate,
            SalesShipmentHeader."Sell-to Customer No.");

        StampWardingFields(SalesShipmentHeader, CargoClassification, DepartureDate);
    end;

    /// <summary>
    /// Determines whether a shipment carries magical or hazardous cargo.
    /// Reads the PTEWardingRequired and PTECargoClassification fields set
    /// upstream on the shipment header during scroll order processing.
    /// Returns true when warding is required; sets CargoClassification accordingly.
    /// </summary>
    local procedure EvaluateWardingRequirement(
        SalesShipmentHeader: Record "Sales Shipment Header";
        var WardingRequired: Boolean;
        var CargoClassification: Text[50]): Boolean
    begin
        WardingRequired := SalesShipmentHeader.PTEWardingRequired;
        CargoClassification := SalesShipmentHeader.PTECargoClassification;
        exit(true);
    end;

    /// <summary>
    /// Stamps the departure date as the warding requested date on the shipment header.
    /// The warding order no. will be written back by the Delyra subscriber once it
    /// creates the InboundServiceRequest.
    /// </summary>
    local procedure StampWardingFields(
        var SalesShipmentHeader: Record "Sales Shipment Header";
        CargoClassification: Text[50];
        DepartureDate: Date)
    begin
        SalesShipmentHeader.PTECargoClassification := CargoClassification;
        SalesShipmentHeader.PTEWardingRequestedDate := DepartureDate;
        SalesShipmentHeader.Modify(true);
    end;

    // ================================================================================================
    // INTEGRATION EVENT — consumed by DelyraEnchantmentRefreshServices
    // ================================================================================================

    /// <summary>
    /// Raised when a magical-cargo shipment is confirmed in BranArcaneScrollProcessing.
    /// Subscribers should create an InboundServiceRequest with type HazardousCargoWarding.
    ///
    /// Parameters:
    ///   ShipmentNo          — The confirmed Sales Shipment No.
    ///   CargoClassification — The magical/hazardous classification of the cargo.
    ///   DepartureDate       — The planned shipment departure date; warding must be done before this.
    ///   CustomerNo          — The customer whose cargo is being shipped.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnHazardousCargoShipmentConfirmed(
        ShipmentNo: Code[20];
        CargoClassification: Text[50];
        DepartureDate: Date;
        CustomerNo: Code[20])
    begin
    end;
}
