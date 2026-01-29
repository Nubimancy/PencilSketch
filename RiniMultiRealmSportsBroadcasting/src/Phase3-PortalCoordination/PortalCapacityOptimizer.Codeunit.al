namespace Nubimancy.SportsBroadcasting.Portal;

using Nubimancy.SportsBroadcasting.Enums;

codeunit 55302 "Portal Capacity Optimizer"
{
    /// Runs the portal capacity allocation for an event.
    /// Allocates slots by priority: Fighters > Judges > VIPs > Season Ticket Holders > Loyalty Members > General Public.
    procedure OptimizeCapacity(EventNo: Code[20])
    var
        TotalCapacity: Integer;
        RemainingCapacity: Integer;
    begin
        TotalCapacity := GetTotalPortalCapacity(EventNo);
        RemainingCapacity := TotalCapacity;

        // Allocate in priority order
        RemainingCapacity := AllocateTier(EventNo, "Attendee Tier"::Fighter, RemainingCapacity);
        RemainingCapacity := AllocateTier(EventNo, "Attendee Tier"::Judge, RemainingCapacity);
        RemainingCapacity := AllocateTier(EventNo, "Attendee Tier"::VIP, RemainingCapacity);
        RemainingCapacity := AllocateTier(EventNo, "Attendee Tier"::"Season Ticket Holder", RemainingCapacity);
        RemainingCapacity := AllocateTier(EventNo, "Attendee Tier"::"Loyalty Member", RemainingCapacity);
        RemainingCapacity := AllocateTier(EventNo, "Attendee Tier"::"General Public", RemainingCapacity);

        // Waitlist any remaining unconfirmed
        AssignWaitlistPositions(EventNo);
    end;

    /// Returns the total portal capacity for an event from all assigned portal mages.
    procedure GetTotalPortalCapacity(EventNo: Code[20]): Integer
    var
        PortalMageService: Record "Portal Mage Service";
        TotalCapacity: Integer;
    begin
        PortalMageService.SetRange(Active, true);
        if PortalMageService.FindSet() then
            repeat
                TotalCapacity += PortalMageService."Total Daily Capacity";
            until PortalMageService.Next() = 0;
        exit(TotalCapacity);
    end;

    /// Allocates portal slots for a specific attendee tier.
    /// Returns remaining capacity after allocation.
    local procedure AllocateTier(EventNo: Code[20]; Tier: Enum "Attendee Tier"; RemainingCapacity: Integer): Integer
    var
        Reservation: Record "Portal Reservation";
        Allocated: Integer;
    begin
        Reservation.SetRange("Event No.", EventNo);
        Reservation.SetRange("Attendee Tier", Tier);
        Reservation.SetRange("Reservation Status", "Portal Reservation Status"::Requested);
        if Reservation.FindSet() then
            repeat
                if RemainingCapacity > 0 then begin
                    Reservation."Reservation Status" := "Portal Reservation Status"::Confirmed;
                    Reservation.Modify(true);
                    RemainingCapacity -= 1;
                    Allocated += 1;
                end;
            until Reservation.Next() = 0;
        exit(RemainingCapacity);
    end;

    /// Assigns waitlist positions to unconfirmed reservations.
    local procedure AssignWaitlistPositions(EventNo: Code[20])
    var
        Reservation: Record "Portal Reservation";
        WaitlistPos: Integer;
    begin
        WaitlistPos := 1;
        Reservation.SetRange("Event No.", EventNo);
        Reservation.SetRange("Reservation Status", "Portal Reservation Status"::Requested);
        if Reservation.FindSet() then
            repeat
                Reservation."Reservation Status" := "Portal Reservation Status"::Waitlisted;
                Reservation."Waitlist Position" := WaitlistPos;
                Reservation.Modify(true);
                WaitlistPos += 1;
            until Reservation.Next() = 0;
    end;

    /// Recalculates allocations when capacity changes (e.g., a mage increases capacity).
    procedure ReallocateFromWaitlist(EventNo: Code[20])
    var
        Reservation: Record "Portal Reservation";
        ConfirmedCount: Integer;
        TotalCapacity: Integer;
    begin
        TotalCapacity := GetTotalPortalCapacity(EventNo);

        Reservation.SetRange("Event No.", EventNo);
        Reservation.SetRange("Reservation Status", "Portal Reservation Status"::Confirmed);
        ConfirmedCount := Reservation.Count();

        if ConfirmedCount >= TotalCapacity then
            exit;

        Reservation.SetRange("Reservation Status", "Portal Reservation Status"::Waitlisted);
        Reservation.SetCurrentKey("Event No.", "Waitlist Position");
        if Reservation.FindSet() then
            repeat
                if ConfirmedCount < TotalCapacity then begin
                    Reservation."Reservation Status" := "Portal Reservation Status"::Confirmed;
                    Reservation."Waitlist Position" := 0;
                    Reservation.Modify(true);
                    ConfirmedCount += 1;
                end;
            until Reservation.Next() = 0;

        AssignWaitlistPositions(EventNo);
    end;

    /// Returns a summary of allocation counts per tier for an event.
    procedure GetAllocationSummary(EventNo: Code[20]; var Fighters: Integer; var Judges: Integer; var VIPs: Integer; var Spectators: Integer; var Waitlisted: Integer)
    var
        Reservation: Record "Portal Reservation";
    begin
        Reservation.SetRange("Event No.", EventNo);
        Reservation.SetRange("Reservation Status", "Portal Reservation Status"::Confirmed);

        Reservation.SetRange("Attendee Tier", "Attendee Tier"::Fighter);
        Fighters := Reservation.Count();

        Reservation.SetRange("Attendee Tier", "Attendee Tier"::Judge);
        Judges := Reservation.Count();

        Reservation.SetRange("Attendee Tier", "Attendee Tier"::VIP);
        VIPs := Reservation.Count();

        Reservation.SetFilter("Attendee Tier", '%1|%2|%3',
            "Attendee Tier"::"Season Ticket Holder",
            "Attendee Tier"::"Loyalty Member",
            "Attendee Tier"::"General Public");
        Spectators := Reservation.Count();

        Reservation.SetRange("Attendee Tier");
        Reservation.SetRange("Reservation Status", "Portal Reservation Status"::Waitlisted);
        Waitlisted := Reservation.Count();
    end;
}
