namespace Nubimancy.MysticalRoute.Portal;

using Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Manages portal reservations and availability checking.
/// Handles portal booking, capacity management, and cost calculation.
/// </summary>
codeunit 50002 "Portal Service Integration"
{
    /// <summary>
    /// Checks if a portal service has available capacity on a given date.
    /// </summary>
    procedure CheckAvailability(PortalServiceCode: Code[20]; ReservationDate: Date): Boolean
    var
        PortalService: Record "Portal Service";
        PortalReservation: Record "Portal Reservation";
        BookedCount: Integer;
    begin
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

        exit(BookedCount < PortalService."Daily Capacity");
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
    begin
        if not PortalService.Get(PortalServiceCode) then
            Error('Portal service %1 not found.', PortalServiceCode);

        if PortalService.Status <> "Portal Service Status"::Active then
            Error('Portal service %1 is not active (status: %2).', PortalServiceCode, PortalService.Status);

        // Validate capacity
        if not CheckAvailability(PortalServiceCode, ReservationDate) then
            Error('Portal service %1 is fully booked for %2. Next available: %3.',
                PortalServiceCode, ReservationDate,
                FindNextAvailableDate(PortalServiceCode, CalcDate('<+1D>', ReservationDate)));

        // Validate weight
        if (PortalService."Max Weight (kg)" > 0) and (Weight > PortalService."Max Weight (kg)") then
            Error('Shipment weight %1 kg exceeds portal capacity (%2 kg > %3 kg limit).',
                Weight, Weight, PortalService."Max Weight (kg)");

        // Validate volume
        if (PortalService."Max Volume (cbm)" > 0) and (Volume > PortalService."Max Volume (cbm)") then
            Error('Shipment volume %1 cbm exceeds portal capacity (%2 cbm limit).',
                Volume, PortalService."Max Volume (cbm)");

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

        exit(PortalReservation."Entry No.");
    end;

    /// <summary>
    /// Confirms a pending reservation.
    /// </summary>
    procedure ConfirmReservation(EntryNo: Integer)
    var
        PortalReservation: Record "Portal Reservation";
    begin
        PortalReservation.Get(EntryNo);
        if PortalReservation.Status <> "Reservation Status"::Pending then
            Error('Reservation %1 cannot be confirmed (current status: %2).', EntryNo, PortalReservation.Status);

        PortalReservation.Status := "Reservation Status"::Confirmed;
        PortalReservation."Confirmed DateTime" := CurrentDateTime();
        PortalReservation.Modify(true);
    end;

    /// <summary>
    /// Cancels a reservation.
    /// </summary>
    procedure CancelReservation(EntryNo: Integer; Reason: Text)
    var
        PortalReservation: Record "Portal Reservation";
    begin
        PortalReservation.Get(EntryNo);
        if PortalReservation.Status in ["Reservation Status"::Completed, "Reservation Status"::Cancelled] then
            Error('Reservation %1 cannot be cancelled (current status: %2).', EntryNo, PortalReservation.Status);

        PortalReservation.Status := "Reservation Status"::Cancelled;
        PortalReservation."Cancelled DateTime" := CurrentDateTime();
        PortalReservation."Cancellation Reason" := CopyStr(Reason, 1, 250);
        PortalReservation.Modify(true);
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
    begin
        PortalReservation.Get(EntryNo);
        if PortalReservation.Status <> "Reservation Status"::Confirmed then
            Error('Reservation %1 must be confirmed before transit.', EntryNo);

        PortalReservation.Status := "Reservation Status"::"In Transit";
        PortalReservation.Modify(true);
    end;

    /// <summary>
    /// Marks a reservation as completed.
    /// </summary>
    procedure CompleteReservation(EntryNo: Integer)
    var
        PortalReservation: Record "Portal Reservation";
    begin
        PortalReservation.Get(EntryNo);
        PortalReservation.Status := "Reservation Status"::Completed;
        PortalReservation.Modify(true);
    end;
}
