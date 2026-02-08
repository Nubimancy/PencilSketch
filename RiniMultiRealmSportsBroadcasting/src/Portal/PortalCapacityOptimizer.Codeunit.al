namespace Nubimancy.SportsBroadcasting.Portal;

codeunit 55020 "Portal Capacity Optimizer"
{
    /// <summary>
    /// Optimizes portal capacity allocation for The Peak championship.
    /// Priority: Fighters > Judges > VIPs > Spectators (by tier).
    /// Maximizes total attendees within portal capacity constraints.
    /// </summary>

    procedure OptimizeCapacity(EventNo: Code[20]; var TotalCapacity: Integer; var AllocationResult: Text): Boolean
    var
        PortalReservation: Record "Portal Reservation";
        PortalMageService: Record "Portal Mage Service";
        FightersNeeded: Integer;
        JudgesNeeded: Integer;
        VIPsNeeded: Integer;
        Tier1Spectators: Integer;
        Tier2Spectators: Integer;
        Tier3Spectators: Integer;
        RemainingCapacity: Integer;
    begin
        // Calculate total available portal capacity
        TotalCapacity := 0;
        PortalMageService.SetRange(Status, PortalMageService.Status::Active);
        PortalMageService.SetRange("Peak Championship Approved", true);
        PortalMageService.SetLoadFields("Available Capacity");
        if PortalMageService.FindSet() then
            repeat
                TotalCapacity += PortalMageService."Available Capacity";
            until PortalMageService.Next() = 0;

        // Get attendee requirements
        GetAttendeeRequirements(EventNo, FightersNeeded, JudgesNeeded, VIPsNeeded, Tier1Spectators, Tier2Spectators, Tier3Spectators);

        RemainingCapacity := TotalCapacity;

        // Allocate with priority: Fighters (required)
        if not AllocateCapacity(EventNo, "Attendee Type"::Fighters, FightersNeeded, RemainingCapacity) then begin
            AllocationResult := StrSubstNo('CRITICAL: Insufficient capacity for fighters. Required: %1, Available: %2',
                FightersNeeded, RemainingCapacity);
            exit(false);
        end;

        // Allocate Judges (required)
        if not AllocateCapacity(EventNo, "Attendee Type"::Judges, JudgesNeeded, RemainingCapacity) then begin
            AllocationResult := StrSubstNo('CRITICAL: Insufficient capacity for judges. Required: %1, Available: %2',
                JudgesNeeded, RemainingCapacity);
            exit(false);
        end;

        // Allocate VIPs (priority)
        AllocateCapacity(EventNo, "Attendee Type"::VIP, VIPsNeeded, RemainingCapacity);

        // Allocate Tier 1 Spectators (season ticket holders)
        AllocateCapacity(EventNo, "Attendee Type"::"Tier 1 Spectators", Tier1Spectators, RemainingCapacity);

        // Allocate Tier 2 Spectators (loyalty members)
        AllocateCapacity(EventNo, "Attendee Type"::"Tier 2 Spectators", Tier2Spectators, RemainingCapacity);

        // Allocate Tier 3 Spectators (general public)
        AllocateCapacity(EventNo, "Attendee Type"::"Tier 3 Spectators", Tier3Spectators, RemainingCapacity);

        AllocationResult := BuildAllocationSummary(EventNo, TotalCapacity, RemainingCapacity);
        exit(true);
    end;

    local procedure GetAttendeeRequirements(EventNo: Code[20]; var FightersNeeded: Integer; var JudgesNeeded: Integer; var VIPsNeeded: Integer; var Tier1: Integer; var Tier2: Integer; var Tier3: Integer)
    begin
        // Integration point: Get actual requirements from event/tournament data
        // For Peak Championship: 16 fighters, 5 judges standard
        FightersNeeded := 16;
        JudgesNeeded := 5;
        VIPsNeeded := 20;
        Tier1 := 150; // Season ticket holders
        Tier2 := 200; // Loyalty members
        Tier3 := 500; // General public demand
    end;

    local procedure AllocateCapacity(EventNo: Code[20]; AttendeeType: Enum "Attendee Type"; Requested: Integer; var RemainingCapacity: Integer): Boolean
    var
        PortalReservation: Record "Portal Reservation";
        Allocated: Integer;
    begin
        if Requested > RemainingCapacity then
            Allocated := RemainingCapacity
        else
            Allocated := Requested;

        if Allocated > 0 then begin
            CreateReservation(EventNo, AttendeeType, Allocated);
            RemainingCapacity -= Allocated;
        end;

        exit(Allocated >= Requested);
    end;

    local procedure CreateReservation(EventNo: Code[20]; AttendeeType: Enum "Attendee Type"; Capacity: Integer)
    var
        PortalReservation: Record "Portal Reservation";
        ReservationNo: Code[20];
    begin
        ReservationNo := GetNextReservationNo();

        PortalReservation.Init();
        PortalReservation."Reservation No." := ReservationNo;
        PortalReservation."Event No." := EventNo;
        PortalReservation."Attendee Type" := AttendeeType;
        PortalReservation."Reserved Capacity" := Capacity;
        PortalReservation.Status := PortalReservation.Status::Pending;
        PortalReservation.Insert();
    end;

    local procedure GetNextReservationNo(): Code[20]
    var
        PortalReservation: Record "Portal Reservation";
        NewNo: Integer;
    begin
        if PortalReservation.FindLast() then begin
            if Evaluate(NewNo, CopyStr(PortalReservation."Reservation No.", 3)) then
                exit('PR' + Format(NewNo + 1, 0, '<Integer,6><Filler Character,0>'));
        end;
        exit('PR000001');
    end;

    local procedure BuildAllocationSummary(EventNo: Code[20]; TotalCapacity: Integer; RemainingCapacity: Integer): Text
    var
        PortalReservation: Record "Portal Reservation";
        Summary: Text;
        AllocatedCapacity: Integer;
        FillPercentage: Decimal;
    begin
        AllocatedCapacity := TotalCapacity - RemainingCapacity;
        if TotalCapacity > 0 then
            FillPercentage := (AllocatedCapacity / TotalCapacity) * 100
        else
            FillPercentage := 0;

        Summary := StrSubstNo('Portal Capacity Optimization Results:\Total Capacity: %1\Allocated: %2\Remaining: %3\Fill Rate: %4%%\',
            TotalCapacity, AllocatedCapacity, RemainingCapacity, Round(FillPercentage, 0.01));

        Summary += '\Allocation by Attendee Type:\';

        PortalReservation.SetRange("Event No.", EventNo);
        PortalReservation.SetLoadFields("Attendee Type", "Reserved Capacity");
        if PortalReservation.FindSet() then
            repeat
                Summary += StrSubstNo('- %1: %2 slots\', PortalReservation."Attendee Type", PortalReservation."Reserved Capacity");
            until PortalReservation.Next() = 0;

        exit(Summary);
    end;

    procedure CalculateReservationCost(var PortalReservation: Record "Portal Reservation")
    var
        PortalMageService: Record "Portal Mage Service";
        TotalCost: Decimal;
    begin
        if not PortalMageService.Get(PortalReservation."Portal Service Code") then
            exit;

        TotalCost := PortalReservation."Reserved Capacity" * PortalMageService."Cost per Person";

        if TotalCost < PortalMageService."Minimum Booking Fee" then
            TotalCost := PortalMageService."Minimum Booking Fee";

        PortalReservation."Total Cost" := TotalCost;
        PortalReservation.Modify();
    end;

    procedure GetWaitlistCount(EventNo: Code[20]; AttendeeType: Enum "Attendee Type"): Integer
    begin
        // Integration point: Calculate waitlist based on demand vs allocated capacity
        // Returns number of attendees on waitlist for given type
        exit(0); // Placeholder
    end;
}
