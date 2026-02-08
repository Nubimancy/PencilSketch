namespace Nubimancy.Supply.Warehouse;

codeunit 81030 WarehouseWorkflowManager
{
    /// <summary>
    /// Gets the current utilization percentage for a specific warehouse zone.
    /// </summary>
    /// <param name="LocationCode">The location code.</param>
    /// <param name="ZoneCode">The zone code.</param>
    /// <returns>The utilization percentage (0-100).</returns>
    procedure GetZoneUtilization(LocationCode: Code[10]; ZoneCode: Code[20]): Decimal
    var
        WarehouseZone: Record "Warehouse Zone";
        IntEvents: Codeunit IntegrationEvents;
        UtilizationPct: Decimal;
        IsHandled: Boolean;
    begin
        UtilizationPct := 0;
        IntEvents.OnBeforeGetZoneUtilization(LocationCode, ZoneCode, UtilizationPct, IsHandled);
        if IsHandled then
            exit(UtilizationPct);

        if not WarehouseZone.Get(ZoneCode, LocationCode) then
            exit(0);

        if WarehouseZone.Capacity = 0 then
            exit(0);

        UtilizationPct := (WarehouseZone."Current Utilization" / WarehouseZone.Capacity) * 100;

        IntEvents.OnAfterGetZoneUtilization(LocationCode, ZoneCode, UtilizationPct);
        exit(UtilizationPct);
    end;

    /// <summary>
    /// Allocates shared warehouse costs based on the cost allocation percentage.
    /// </summary>
    /// <param name="LocationCode">The location code.</param>
    /// <param name="TotalCost">The total cost to allocate.</param>
    /// <returns>The allocated cost for this location.</returns>
    procedure AllocateSharedCost(LocationCode: Code[10]; TotalCost: Decimal): Decimal
    var
        WarehouseZone: Record "Warehouse Zone";
        IntEvents: Codeunit IntegrationEvents;
        AllocatedCost: Decimal;
        TotalAllocationPct: Decimal;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeAllocateSharedCost(LocationCode, TotalCost, IsHandled);
        if IsHandled then
            exit(0);

        AllocatedCost := 0;
        TotalAllocationPct := 0;

        WarehouseZone.SetRange("Location Code", LocationCode);
        WarehouseZone.SetRange("Shared Facility", true);
        WarehouseZone.SetLoadFields("Cost Allocation Pct");
        if WarehouseZone.FindSet() then
            repeat
                TotalAllocationPct += WarehouseZone."Cost Allocation Pct";
            until WarehouseZone.Next() = 0;

        if TotalAllocationPct > 0 then
            AllocatedCost := TotalCost * (TotalAllocationPct / 100);

        IntEvents.OnAfterAllocateSharedCost(LocationCode, TotalCost);

        exit(AllocatedCost);
    end;

    /// <summary>
    /// Finds an available warehouse zone of the specified type with available capacity.
    /// </summary>
    /// <param name="LocationCode">The location code.</param>
    /// <param name="ZoneType">The zone type (Option value).</param>
    /// <returns>The code of an available zone, or empty if none found.</returns>
    procedure FindAvailableZone(LocationCode: Code[10]; ZoneType: Integer): Code[20]
    var
        WarehouseZone: Record "Warehouse Zone";
    begin
        WarehouseZone.SetRange("Location Code", LocationCode);
        WarehouseZone.SetRange("Zone Type", ZoneType);
        WarehouseZone.SetLoadFields(Capacity, "Current Utilization", Code);
        if WarehouseZone.FindSet() then
            repeat
                if (WarehouseZone.Capacity > 0) and
                   (WarehouseZone."Current Utilization" < WarehouseZone.Capacity)
                then
                    exit(WarehouseZone.Code);
            until WarehouseZone.Next() = 0;

        exit('');
    end;
}
