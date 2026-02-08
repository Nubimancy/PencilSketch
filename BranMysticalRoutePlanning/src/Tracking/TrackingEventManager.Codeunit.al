namespace Nubimancy.MysticalRoute.Tracking;

using Nubimancy.MysticalRoute.Geographic;
using Nubimancy.MysticalRoute.Route;
using Bran.RoutePlanning;

/// <summary>
/// Creates, updates, and distributes tracking events for shipment progress.
/// Manages the full lifecycle of delivery tracking from departure to confirmation.
/// </summary>
codeunit 50003 TrackingEventManager
{
    /// <summary>
    /// Creates a new tracking event and updates the transfer header with latest tracking info.
    /// Event timestamps match actual event occurrence, not system time.
    /// </summary>
    procedure CreateTrackingEvent(TransferOrderNo: Code[20]; TrackingRef: Code[30]; EventType: Enum "Tracking Event Type"; EventDateTime: DateTime; LocationCode: Code[10]; LocationName: Text[100]; Description: Text[250]): Integer
    var
        TrackingEvent: Record "Tracking Event";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeLogTrackingEvent(TransferOrderNo, EventType, Description, IsHandled);
        if IsHandled then
            exit(0);

        TrackingEvent.Init();
        TrackingEvent."Transfer Order No." := TransferOrderNo;
        TrackingEvent."Tracking Reference" := TrackingRef;
        TrackingEvent."Event Type" := EventType;
        TrackingEvent."Event DateTime" := EventDateTime;
        TrackingEvent."Recorded DateTime" := CurrentDateTime();
        TrackingEvent."Location Code" := LocationCode;
        TrackingEvent."Location Name" := LocationName;
        TrackingEvent.Description := Description;
        TrackingEvent."Customer Visible" := true;
        TrackingEvent.Insert(true);

        UpdateTransferHeaderTracking(TransferOrderNo, TrackingEvent);

        IntEvents.OnAfterLogTrackingEvent(TrackingEvent);

        exit(TrackingEvent."Entry No.");
    end;

    /// <summary>
    /// Creates a portal transition tracking event.
    /// </summary>
    procedure CreatePortalTransitionEvent(TransferOrderNo: Code[20]; TrackingRef: Code[30]; EventDateTime: DateTime; LocationCode: Code[10]; LocationName: Text[100]; PortalServiceCode: Code[20])
    var
        TrackingEvent: Record "Tracking Event";
        EntryNo: Integer;
    begin
        EntryNo := CreateTrackingEvent(
            TransferOrderNo, TrackingRef,
            "Tracking Event Type"::"Portal Transition",
            EventDateTime, LocationCode, LocationName,
            'Portal transition via ' + PortalServiceCode);

        TrackingEvent.Get(EntryNo);
        TrackingEvent."Portal Service Code" := PortalServiceCode;
        TrackingEvent.Modify(true);
    end;

    /// <summary>
    /// Creates a route change event with ETA recalculation.
    /// </summary>
    procedure CreateRouteChangeEvent(TransferOrderNo: Code[20]; TrackingRef: Code[30]; EventDateTime: DateTime; LocationCode: Code[10]; LocationName: Text[100]; Reason: Text[250]; NewEstArrival: DateTime)
    var
        TrackingEvent: Record "Tracking Event";
        TransferHeader: Record "Transfer Header";
        EntryNo: Integer;
    begin
        EntryNo := CreateTrackingEvent(
            TransferOrderNo, TrackingRef,
            "Tracking Event Type"::"Route Change",
            EventDateTime, LocationCode, LocationName,
            Reason);

        TrackingEvent.Get(EntryNo);
        // Store previous estimate
        if TransferHeader.Get(TransferOrderNo) then
            TrackingEvent."Previous Est. Arrival" := TransferHeader."Est. Arrival DateTime";
        TrackingEvent."New Est. Arrival" := NewEstArrival;
        TrackingEvent.Modify(true);

        // Update transfer header with new ETA
        if TransferHeader.Get(TransferOrderNo) then begin
            TransferHeader."Est. Arrival DateTime" := NewEstArrival;
            TransferHeader.Modify(true);
        end;
    end;

    /// <summary>
    /// Creates a delivery confirmed event with sign-off.
    /// </summary>
    procedure CreateDeliveryConfirmation(TransferOrderNo: Code[20]; TrackingRef: Code[30]; EventDateTime: DateTime; LocationCode: Code[10]; LocationName: Text[100]; SignedOffBy: Text[100])
    var
        TrackingEvent: Record "Tracking Event";
        EntryNo: Integer;
    begin
        EntryNo := CreateTrackingEvent(
            TransferOrderNo, TrackingRef,
            "Tracking Event Type"::"Delivery Confirmed",
            EventDateTime, LocationCode, LocationName,
            'Delivery confirmed and signed off');

        TrackingEvent.Get(EntryNo);
        TrackingEvent."Signed Off By" := SignedOffBy;
        TrackingEvent."Sign-Off DateTime" := EventDateTime;
        TrackingEvent.Modify(true);
    end;

    /// <summary>
    /// Returns the most recent tracking event for a transfer order.
    /// </summary>
    procedure GetLatestEvent(TransferOrderNo: Code[20]; var TrackingEvent: Record "Tracking Event"): Boolean
    begin
        TrackingEvent.SetRange("Transfer Order No.", TransferOrderNo);
        TrackingEvent.SetCurrentKey("Transfer Order No.", "Event DateTime");
        exit(TrackingEvent.FindLast());
    end;

    /// <summary>
    /// Returns all customer-visible tracking events for a tracking reference.
    /// </summary>
    procedure GetCustomerEvents(TrackingRef: Code[30]; var TrackingEvent: Record "Tracking Event")
    begin
        TrackingEvent.SetRange("Tracking Reference", TrackingRef);
        TrackingEvent.SetRange("Customer Visible", true);
        TrackingEvent.SetCurrentKey("Tracking Reference", "Event DateTime");
    end;

    /// <summary>
    /// Recalculates the estimated arrival based on route progress and current conditions.
    /// </summary>
    procedure RecalculateEstimatedArrival(TransferOrderNo: Code[20]; RouteCode: Code[20]): DateTime
    var
        Calculator: Codeunit "Advanced Route Calculator";
        TransferHeader: Record "Transfer Header";
        RemainingHours: Decimal;
        TotalHours: Decimal;
        LatestEvent: Record "Tracking Event";
        CompletedSegments: Integer;
    begin
        TotalHours := Calculator.GetTotalTransitTime(RouteCode);

        // Estimate progress from tracking events
        if GetLatestEvent(TransferOrderNo, LatestEvent) then begin
            CompletedSegments := LatestEvent."Segment No.";
            // Rough proportional estimate
            if CompletedSegments > 0 then
                RemainingHours := TotalHours * (1 - (CompletedSegments / 10)) // simplified proportion
            else
                RemainingHours := TotalHours;
        end else
            RemainingHours := TotalHours;

        exit(CurrentDateTime() + Round(RemainingHours * 3600000, 1)); // Convert hours to milliseconds
    end;

    local procedure UpdateTransferHeaderTracking(TransferOrderNo: Code[20]; TrackingEvent: Record "Tracking Event")
    var
        TransferHeader: Record "Transfer Header";
    begin
        if TransferHeader.Get(TransferOrderNo) then begin
            TransferHeader."Last Tracking Event" := TrackingEvent."Event Type";
            TransferHeader."Last Tracking DateTime" := TrackingEvent."Event DateTime";
            TransferHeader."Current Location Code" := TrackingEvent."Location Code";
            TransferHeader.Modify(true);
        end;
    end;
}
