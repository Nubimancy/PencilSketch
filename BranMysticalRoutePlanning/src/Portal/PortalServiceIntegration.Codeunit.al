namespace Nubimancy.MysticalRoute.Portal;

using Nubimancy.MysticalRoute.Geographic;
using Bran.RoutePlanning;

/// <summary>
/// Manages portal reservations and availability checking.
/// Handles portal booking, capacity management, and cost calculation.
/// </summary>
codeunit 50002 PortalServiceIntegration
{
    /// <summary>
    /// Checks if a portal service has available capacity on a given date.
    /// </summary>
    procedure CheckAvailability(PortalServiceCode: Code[20]; ReservationDate: Date): Boolean
    var
        PortalService: Record "Portal Service";
        PortalReservation: Record "Portal Reservation";
        BookedCount: Integer;
        IntEvents: Codeunit IntegrationEvents;
        IsAvailable: Boolean;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCheckAvailability(PortalServiceCode, ReservationDate, IsAvailable, IsHandled);
        if IsHandled then
            exit(IsAvailable);

        if not PortalService.Get(PortalServiceCode) then
            exit(false);

        if PortalService.Status <> "Portal Service Status"::Active then
            exit(false);

        // Count existing reservations for the date
        PortalReservation.SetRange("Portal Service Code", PortalServiceCode);
        PortalReservation.SetRange("Reservation Date", ReservationDate);
        PortalReservation.SetFilter(Status, '%1|%2',
            "Reservation Status"::Pending, "Reservation Status"::Confirmed);
        BookedCount := PortalReservation.Count();

        IsAvailable := BookedCount < PortalService."Daily Capacity";
        IntEvents.OnAfterCheckAvailability(PortalServiceCode, ReservationDate, IsAvailable);

        exit(IsAvailable);
    end;

    /// <summary>
    /// Returns the number of available slots on a given date.
    /// </summary>
    procedure GetAvailableSlots(PortalServiceCode: Code[20]; ReservationDate: Date): Integer
    var
        PortalService: Record "Portal Service";
        PortalReservation: Record "Portal Reservation";
        BookedCount: Integer;
    begin
        if not PortalService.Get(PortalServiceCode) then
            exit(0);

        PortalReservation.SetRange("Portal Service Code", PortalServiceCode);
        PortalReservation.SetRange("Reservation Date", ReservationDate);
        PortalReservation.SetFilter(Status, '%1|%2',
            "Reservation Status"::Pending, "Reservation Status"::Confirmed);
        BookedCount := PortalReservation.Count();

        if PortalService."Daily Capacity" > BookedCount then
            exit(PortalService."Daily Capacity" - BookedCount)
        else
            exit(0);
    end;

    /// <summary>
    /// Finds the next available date for a portal service starting from the given date.
    /// </summary>
    procedure FindNextAvailableDate(PortalServiceCode: Code[20]; StartDate: Date): Date
    var
        CheckDate: Date;
        MaxDays: Integer;
    begin
        CheckDate := StartDate;
        MaxDays := 30; // Look ahead up to 30 days

        while MaxDays > 0 do begin
            if CheckAvailability(PortalServiceCode, CheckDate) then
                exit(CheckDate);
            CheckDate := CalcDate('<+1D>', CheckDate);
            MaxDays -= 1;
        end;

        exit(0D); // No availability found within 30 days
    end;

    /// <summary>
    /// Creates a portal reservation. Returns the entry number or 0 if failed.
    /// </summary>
    procedure CreateReservation(PortalServiceCode: Code[20]; ReservationDate: Date; TransferOrderNo: Code[20]; RouteCode: Code[20]; Weight: Decimal; Volume: Decimal): Integer
    var
        PortalService: Record "Portal Service";
        PortalReservation: Record "Portal Reservation";
        ErrorInfo: ErrorInfo;
        PortalServiceNotFoundErr: Label 'Portal service %1 not found.', Comment = '%1 = Portal Service Code';
        PortalServiceNotActiveErr: Label 'Portal service %1 is not active (status: %2).', Comment = '%1 = Portal Service Code, %2 = Status';
        PortalFullyBookedErr: Label 'Portal service %1 is fully booked for %2. Next available: %3.', Comment = '%1 = Portal Service Code, %2 = Reservation Date, %3 = Next Available Date';
        WeightExceedsCapacityErr: Label 'Shipment weight %1 kg exceeds portal capacity (%2 kg > %3 kg limit).', Comment = '%1 = Weight, %2 = Weight, %3 = Max Weight';
        VolumeExceedsCapacityErr: Label 'Shipment volume %1 cbm exceeds portal capacity (%2 cbm limit).', Comment = '%1 = Volume, %2 = Max Volume';
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCreateReservation(PortalServiceCode, ReservationDate, Weight, Volume, IsHandled);
        if IsHandled then
            exit(0);

        if not PortalService.Get(PortalServiceCode) then begin
            ErrorInfo.Title := PortalServiceNotFoundErr;
            ErrorInfo.Message := StrSubstNo('Portal service code %1 does not exist in the system.', PortalServiceCode);
            ErrorInfo.AddAction('Open Portal Services', Codeunit::"Portal Service Integration", 'OpenPortalServiceList');
            ErrorInfo.AddAction('Create New Portal Service', Codeunit::"Portal Service Integration", 'CreateNewPortalService');
            Error(ErrorInfo);
        end;

        if PortalService.Status <> "Portal Service Status"::Active then begin
            ErrorInfo.Title := PortalServiceNotActiveErr;
            ErrorInfo.Message := StrSubstNo('Portal service %1 has status %2 and cannot accept reservations.', PortalServiceCode, PortalService.Status);
            ErrorInfo.AddAction('View Portal Service', Codeunit::"Portal Service Integration", 'OpenPortalService');
            ErrorInfo.AddAction('Change Status', Codeunit::"Portal Service Integration", 'ChangePortalServiceStatus');
            Error(ErrorInfo);
        end;

        // Validate capacity
        if not CheckAvailability(PortalServiceCode, ReservationDate) then begin
            ErrorInfo.Title := PortalFullyBookedErr;
            ErrorInfo.Message := StrSubstNo('Portal service %1 has no available slots for %2. The next available date is %3.',
                PortalServiceCode, ReservationDate,
                FindNextAvailableDate(PortalServiceCode, CalcDate('<+1D>', ReservationDate)));
            ErrorInfo.AddAction('View Capacity', Codeunit::"Portal Service Integration", 'ViewPortalCapacity');
            ErrorInfo.AddAction('Find Alternative Date', Codeunit::"Portal Service Integration", 'FindAlternativeDate');
            Error(ErrorInfo);
        end;

        // Validate weight
        if (PortalService."Max Weight (kg)" > 0) and (Weight > PortalService."Max Weight (kg)") then begin
            ErrorInfo.Title := WeightExceedsCapacityErr;
            ErrorInfo.Message := StrSubstNo('The shipment weight of %1 kg exceeds the portal''s maximum weight capacity of %2 kg.',
                Weight, PortalService."Max Weight (kg)");
            ErrorInfo.AddAction('View Portal Details', Codeunit::"Portal Service Integration", 'ViewPortalDetails');
            ErrorInfo.AddAction('Adjust Shipment', Codeunit::"Portal Service Integration", 'AdjustShipmentWeight');
            Error(ErrorInfo);
        end;

        // Validate volume
        if (PortalService."Max Volume (cbm)" > 0) and (Volume > PortalService."Max Volume (cbm)") then begin
            ErrorInfo.Title := VolumeExceedsCapacityErr;
            ErrorInfo.Message := StrSubstNo('The shipment volume of %1 cbm exceeds the portal''s maximum volume capacity of %2 cbm.',
                Volume, PortalService."Max Volume (cbm)");
            ErrorInfo.AddAction('View Portal Details', Codeunit::"Portal Service Integration", 'ViewPortalDetails');
            ErrorInfo.AddAction('Adjust Shipment', Codeunit::"Portal Service Integration", 'AdjustShipmentVolume');
            Error(ErrorInfo);
        end;

        // Create the reservation
        PortalReservation.Init();
        PortalReservation."Portal Service Code" := PortalServiceCode;
        PortalReservation."Reservation Date" := ReservationDate;
        PortalReservation."Transfer Order No." := TransferOrderNo;
        PortalReservation."Route Code" := RouteCode;
        PortalReservation."Shipment Weight (kg)" := Weight;
        PortalReservation."Shipment Volume (cbm)" := Volume;
        PortalReservation."Estimated Cost" := CalculatePortalCost(PortalServiceCode, Weight);
        PortalReservation.Status := "Reservation Status"::Pending;
        PortalReservation."Created DateTime" := CurrentDateTime();
        PortalReservation.Insert(true);

        IntEvents.OnAfterCreateReservation(PortalReservation);

        exit(PortalReservation."Entry No.");
    end;

    /// <summary>
    /// Confirms a pending reservation.
    /// </summary>
    procedure ConfirmReservation(EntryNo: Integer)
    var
        PortalReservation: Record "Portal Reservation";
        ErrorInfo: ErrorInfo;
        CannotConfirmErr: Label 'Reservation %1 cannot be confirmed (current status: %2).', Comment = '%1 = Entry No., %2 = Status';
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        PortalReservation.Get(EntryNo);

        IntEvents.OnBeforeConfirmReservation(PortalReservation, IsHandled);
        if IsHandled then
            exit;

        if PortalReservation.Status <> "Reservation Status"::Pending then begin
            ErrorInfo.Title := CannotConfirmErr;
            ErrorInfo.Message := StrSubstNo('Reservation %1 has status %2 and can only be confirmed when status is Pending.',
                EntryNo, PortalReservation.Status);
            ErrorInfo.AddAction('View Reservation', Codeunit::"Portal Service Integration", 'ViewReservation');
            ErrorInfo.AddAction('Change Status', Codeunit::"Portal Service Integration", 'ChangeReservationStatus');
            Error(ErrorInfo);
        end;

        PortalReservation.Status := "Reservation Status"::Confirmed;
        PortalReservation."Confirmed DateTime" := CurrentDateTime();
        PortalReservation.Modify(true);

        IntEvents.OnAfterConfirmReservation(PortalReservation);
    end;

    /// <summary>
    /// Cancels a reservation.
    /// </summary>
    procedure CancelReservation(EntryNo: Integer; Reason: Text)
    var
        PortalReservation: Record "Portal Reservation";
        ErrorInfo: ErrorInfo;
        CannotCancelErr: Label 'Reservation %1 cannot be cancelled (current status: %2).', Comment = '%1 = Entry No., %2 = Status';
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        PortalReservation.Get(EntryNo);

        IntEvents.OnBeforeCancelReservation(PortalReservation, IsHandled);
        if IsHandled then
            exit;

        if PortalReservation.Status in ["Reservation Status"::Completed, "Reservation Status"::Cancelled] then begin
            ErrorInfo.Title := CannotCancelErr;
            ErrorInfo.Message := StrSubstNo('Reservation %1 has status %2 and cannot be cancelled. Completed and cancelled reservations are final.',
                EntryNo, PortalReservation.Status);
            ErrorInfo.AddAction('View Reservation', Codeunit::"Portal Service Integration", 'ViewReservation');
            Error(ErrorInfo);
        end;

        PortalReservation.Status := "Reservation Status"::Cancelled;
        PortalReservation."Cancelled DateTime" := CurrentDateTime();
        PortalReservation."Cancellation Reason" := CopyStr(Reason, 1, 250);
        PortalReservation.Modify(true);

        IntEvents.OnAfterCancelReservation(PortalReservation);
    end;

    /// <summary>
    /// Calculates the cost for a portal service based on base cost + weight.
    /// </summary>
    procedure CalculatePortalCost(PortalServiceCode: Code[20]; Weight: Decimal): Decimal
    var
        PortalService: Record "Portal Service";
    begin
        if not PortalService.Get(PortalServiceCode) then
            exit(0);

        exit(PortalService."Base Cost" + (Weight * PortalService."Cost per kg"));
    end;

    /// <summary>
    /// Marks a reservation as in-transit.
    /// </summary>
    procedure SetReservationInTransit(EntryNo: Integer)
    var
        PortalReservation: Record "Portal Reservation";
        ErrorInfo: ErrorInfo;
        MustBeConfirmedErr: Label 'Reservation %1 must be confirmed before transit.', Comment = '%1 = Entry No.';
    begin
        PortalReservation.Get(EntryNo);
        if PortalReservation.Status <> "Reservation Status"::Confirmed then begin
            ErrorInfo.Title := MustBeConfirmedErr;
            ErrorInfo.Message := StrSubstNo('Reservation %1 has status %2 but must be Confirmed before it can be set to In Transit.',
                EntryNo, PortalReservation.Status);
            ErrorInfo.AddAction('View Reservation', Codeunit::"Portal Service Integration", 'ViewReservation');
            ErrorInfo.AddAction('Confirm Reservation', Codeunit::"Portal Service Integration", 'ConfirmReservation');
            Error(ErrorInfo);
        end;

        PortalReservation.Status := "Reservation Status"::"In Transit";
        PortalReservation.Modify(true);
    end;

    /// <summary>
    /// Marks a reservation as completed.
    /// </summary>
    procedure CompleteReservation(EntryNo: Integer)
    var
        PortalReservation: Record "Portal Reservation";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        PortalReservation.Get(EntryNo);

        IntEvents.OnBeforeCompleteReservation(PortalReservation, IsHandled);
        if IsHandled then
            exit;

        PortalReservation.Status := "Reservation Status"::Completed;
        PortalReservation.Modify(true);

        IntEvents.OnAfterCompleteReservation(PortalReservation);
    end;
}
