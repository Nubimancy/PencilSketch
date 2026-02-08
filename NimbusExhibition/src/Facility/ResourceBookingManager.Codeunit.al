namespace Nubimancy.Exhibition.Facility;

using Nubimancy.Exhibition;
using Nubimancy.Exhibition.Event;

codeunit 82020 ResourceBookingManager
{
    procedure CheckBookingConflict(ResourceNo: Code[20]; StartDate: Date; EndDate: Date): Boolean
    var
        IntEvents: Codeunit IntegrationEvents;
        EventScheduleEntry: Record "Event Schedule Entry";
        Resource: Record Resource;
        HasConflict: Boolean;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCheckBookingConflict(ResourceNo, StartDate, EndDate, HasConflict, IsHandled);
        if IsHandled then
            exit(HasConflict);

        // If resource doesn't exist or conflict check is disabled, no conflict
        if not Resource.Get(ResourceNo) then
            exit(false);

        if not Resource."Booking Conflict Check" then
            exit(false);

        // Check for any overlapping schedule entries for this resource
        EventScheduleEntry.SetRange("Resource No.", ResourceNo);
        EventScheduleEntry.SetFilter("Schedule Date", '%1..%2', StartDate, EndDate);
        HasConflict := not EventScheduleEntry.IsEmpty();

        IntEvents.OnAfterCheckBookingConflict(ResourceNo, StartDate, EndDate, HasConflict);
        exit(HasConflict);
    end;

    procedure BookResource(ResourceNo: Code[20]; EventNo: Code[20]; StartDate: Date; EndDate: Date): Boolean
    var
        IntEvents: Codeunit IntegrationEvents;
        EventScheduleEntry: Record "Event Schedule Entry";
        CurrentDate: Date;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeBookResource(EventNo, ResourceNo, StartDate, EndDate, IsHandled);
        if IsHandled then
            exit(true);

        // Check for conflicts first
        if CheckBookingConflict(ResourceNo, StartDate, EndDate) then
            exit(false);

        // Create schedule entries for each date in the range
        CurrentDate := StartDate;
        while CurrentDate <= EndDate do begin
            EventScheduleEntry.Init();
            EventScheduleEntry."Event No." := EventNo;
            EventScheduleEntry."Schedule Date" := CurrentDate;
            EventScheduleEntry."Resource No." := ResourceNo;
            EventScheduleEntry.Description := 'Resource Booking';
            EventScheduleEntry.Insert(true);
            CurrentDate := CalcDate('<+1D>', CurrentDate);
        end;

        IntEvents.OnAfterBookResource(EventScheduleEntry);
        exit(true);
    end;

    procedure GetAvailableResources(FacilityType: Enum FacilityType; StartDate: Date; EndDate: Date; var TempResource: Record Resource temporary)
    var
        Resource: Record Resource;
        FacilityProfile: Record "Facility Profile";
    begin
        TempResource.Reset();
        TempResource.DeleteAll();

        // Find all facilities of the specified type that are active
        FacilityProfile.SetRange("Facility Type", FacilityType);
        FacilityProfile.SetRange(Active, true);
        if FacilityProfile.FindSet() then
            repeat
                // Find resources associated with this facility
                Resource.SetRange("Facility Code", FacilityProfile.Code);
                if Resource.FindSet() then
                    repeat
                        // Check if resource is available (no conflicts)
                        if not CheckBookingConflict(Resource."No.", StartDate, EndDate) then begin
                            TempResource := Resource;
                            TempResource.Insert();
                        end;
                    until Resource.Next() = 0;
            until FacilityProfile.Next() = 0;
    end;
}
