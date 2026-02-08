namespace Nubimancy.SportsBroadcasting.Integration;

using Nubimancy.SportsBroadcasting.Portal;

codeunit 55042 "Portal Service Coordinator"
{
    /// <summary>
    /// Coordinates with Delyra's Portal Travel Services for Peak championship logistics.
    /// Manages portal service bookings and capacity coordination.
    /// </summary>

    procedure SyncPortalServicesFromDelyra()
    var
        PortalMageService: Record "Portal Mage Service";
    begin
        // Integration point: Sync portal mage services from Delyra's Portal Travel Services PTE
        // This would pull available portal mages, their capacity, pricing, and availability
        // For now, this is a placeholder for the integration

        // Example: Create sample portal service if none exist
        if not PortalMageService.FindFirst() then
            CreateSamplePortalServices();
    end;

    local procedure CreateSamplePortalServices()
    var
        PortalMageService: Record "Portal Mage Service";
    begin
        // Sample portal service 1
        PortalMageService.Init();
        PortalMageService."Service Code" := 'PORTAL-001';
        PortalMageService."Mage Name" := 'Archmage Teleportus';
        PortalMageService."Service Provider" := 'Delyra Portal Travel Services';
        PortalMageService."Base City Code" := 'CITY-001';
        PortalMageService.Specialization := PortalMageService.Specialization::"Mountain Terrain";
        PortalMageService."Max Capacity per Portal" := 50;
        PortalMageService."Daily Portal Limit" := 10;
        PortalMageService."Available Capacity" := 500;
        PortalMageService."Cost per Person" := 25;
        PortalMageService."Minimum Booking Fee" := 500;
        PortalMageService."Reliability Rating" := 95;
        PortalMageService.Status := PortalMageService.Status::Active;
        PortalMageService."Peak Championship Approved" := true;
        PortalMageService.Insert();

        // Sample portal service 2
        PortalMageService.Init();
        PortalMageService."Service Code" := 'PORTAL-002';
        PortalMageService."Mage Name" := 'Portal Master Vortex';
        PortalMageService."Service Provider" := 'Delyra Portal Travel Services';
        PortalMageService."Base City Code" := 'CITY-002';
        PortalMageService.Specialization := PortalMageService.Specialization::"Mass Transport";
        PortalMageService."Max Capacity per Portal" := 100;
        PortalMageService."Daily Portal Limit" := 5;
        PortalMageService."Available Capacity" := 500;
        PortalMageService."Cost per Person" := 20;
        PortalMageService."Minimum Booking Fee" := 1000;
        PortalMageService."Reliability Rating" := 90;
        PortalMageService.Status := PortalMageService.Status::Active;
        PortalMageService."Peak Championship Approved" := true;
        PortalMageService.Insert();
    end;

    procedure RequestPortalCapacityIncrease(ServiceCode: Code[20]; AdditionalCapacity: Integer): Boolean
    var
        PortalMageService: Record "Portal Mage Service";
    begin
        // Integration point: Request capacity increase from Delyra's services
        if not PortalMageService.Get(ServiceCode) then
            exit(false);

        // For now, simulate approval
        PortalMageService."Available Capacity" += AdditionalCapacity;
        PortalMageService.Modify();

        exit(true);
    end;

    procedure ConfirmPortalReservationWithProvider(ReservationNo: Code[20]): Boolean
    var
        PortalReservation: Record "Portal Reservation";
        PortalMageService: Record "Portal Mage Service";
    begin
        // Integration point: Confirm reservation with Delyra's Portal Travel Services
        if not PortalReservation.Get(ReservationNo) then
            exit(false);

        if not PortalMageService.Get(PortalReservation."Portal Service Code") then
            exit(false);

        // Update available capacity
        PortalMageService."Available Capacity" -= PortalReservation."Reserved Capacity";
        if PortalMageService."Available Capacity" <= 0 then
            PortalMageService.Status := PortalMageService.Status::"Fully Booked";
        PortalMageService.Modify();

        // Update reservation status
        PortalReservation.Status := PortalReservation.Status::Confirmed;
        PortalReservation.Modify();

        exit(true);
    end;

    procedure ReleasePortalReservation(ReservationNo: Code[20]): Boolean
    var
        PortalReservation: Record "Portal Reservation";
        PortalMageService: Record "Portal Mage Service";
    begin
        // Release capacity back to portal service
        if not PortalReservation.Get(ReservationNo) then
            exit(false);

        if not PortalMageService.Get(PortalReservation."Portal Service Code") then
            exit(false);

        PortalMageService."Available Capacity" += PortalReservation."Reserved Capacity";
        if PortalMageService.Status = PortalMageService.Status::"Fully Booked" then
            PortalMageService.Status := PortalMageService.Status::Active;
        PortalMageService.Modify();

        PortalReservation.Status := PortalReservation.Status::Cancelled;
        PortalReservation.Modify();

        exit(true);
    end;

    procedure GetPortalServiceAvailability(EventDate: Date): Text
    var
        PortalMageService: Record "Portal Mage Service";
        TotalCapacity: Integer;
        AvailableCount: Integer;
        Summary: Text;
    begin
        PortalMageService.SetRange(Status, PortalMageService.Status::Active);
        PortalMageService.SetRange("Peak Championship Approved", true);
        PortalMageService.SetLoadFields("Available Capacity");
        if PortalMageService.FindSet() then begin
            repeat
                TotalCapacity += PortalMageService."Available Capacity";
                AvailableCount += 1;
            until PortalMageService.Next() = 0;
        end;

        Summary := StrSubstNo('Available Portal Services: %1 mages, %2 total capacity', AvailableCount, TotalCapacity);
        exit(Summary);
    end;
}
