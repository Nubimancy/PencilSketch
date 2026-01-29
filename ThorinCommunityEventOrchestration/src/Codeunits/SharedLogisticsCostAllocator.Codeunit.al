namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;

codeunit 64001 "Shared Logistics Cost Allocator"
{
    /// <summary>
    /// Calculates fair cost distribution between Thorin and Bran for shared convoys.
    /// Cost allocation formulas: weight-based, volume-based, distance-based, mode-specific adjustments.
    /// </summary>
    procedure AllocateConvoyCosts(var ConvoySchedule: Record "Shared Convoy Schedule")
    var
        CostAllocation: Record "Shared Logistics Cost Allocation";
        TotalWeight: Decimal;
        ThorinPercentage: Decimal;
        BranPercentage: Decimal;
    begin
        if ConvoySchedule."Convoy No." = '' then
            Error('Convoy number must be specified.');

        if ConvoySchedule."Total Convoy Cost" = 0 then
            Error('Total convoy cost must be specified for convoy %1.', ConvoySchedule."Convoy No.");

        // Calculate total weight
        TotalWeight := ConvoySchedule."Thorin Weight (lbs)" + ConvoySchedule."Bran Weight (lbs)";

        if TotalWeight = 0 then
            Error('Total cargo weight is zero. Cannot allocate costs.');

        // Calculate weight-based allocation percentages
        ThorinPercentage := (ConvoySchedule."Thorin Weight (lbs)" / TotalWeight) * 100;
        BranPercentage := (ConvoySchedule."Bran Weight (lbs)" / TotalWeight) * 100;

        // Allocate transport costs (weight-based)
        CreateCostAllocation(ConvoySchedule."Convoy No.",
            CostAllocation."Allocation Type"::Transport,
            ConvoySchedule."Total Convoy Cost",
            CostAllocation."Allocation Method"::"Weight-Based",
            ThorinPercentage,
            BranPercentage);

        // Calculate convoy-level cost allocation
        ConvoySchedule."Thorin Cost Allocation" := ConvoySchedule."Total Convoy Cost" * (ThorinPercentage / 100);
        ConvoySchedule."Bran Cost Allocation" := ConvoySchedule."Total Convoy Cost" * (BranPercentage / 100);
        ConvoySchedule.Modify(true);

        Message('Convoy %1 costs allocated: Thorin=%2%% (%3), Bran=%4%% (%5)',
            ConvoySchedule."Convoy No.",
            Round(ThorinPercentage, 0.01),
            ConvoySchedule."Thorin Cost Allocation",
            Round(BranPercentage, 0.01),
            ConvoySchedule."Bran Cost Allocation");
    end;

    /// <summary>
    /// Calculates warehouse cost allocation based on space utilization.
    /// Shared warehouse utilization tracking and cost allocation.
    /// </summary>
    procedure AllocateWarehouseCosts(ConvoyNo: Code[20]; WarehouseCost: Decimal; ThorinVolume: Integer; BranVolume: Integer)
    var
        CostAllocation: Record "Shared Logistics Cost Allocation";
        TotalVolume: Integer;
        ThorinPercentage: Decimal;
        BranPercentage: Decimal;
    begin
        TotalVolume := ThorinVolume + BranVolume;

        if TotalVolume = 0 then
            Error('Total volume is zero. Cannot allocate warehouse costs.');

        // Calculate volume-based allocation
        ThorinPercentage := (ThorinVolume / TotalVolume) * 100;
        BranPercentage := (BranVolume / TotalVolume) * 100;

        // Create warehouse cost allocation record
        CreateCostAllocation(ConvoyNo,
            CostAllocation."Allocation Type"::Warehouse,
            WarehouseCost,
            CostAllocation."Allocation Method"::"Volume-Based",
            ThorinPercentage,
            BranPercentage);

        Message('Warehouse costs allocated: Thorin=%1%%, Bran=%2%%',
            Round(ThorinPercentage, 0.01),
            Round(BranPercentage, 0.01));
    end;

    /// <summary>
    /// Calculates security cost allocation (equal split for shared security).
    /// </summary>
    procedure AllocateSecurityCosts(ConvoyNo: Code[20]; SecurityCost: Decimal)
    var
        CostAllocation: Record "Shared Logistics Cost Allocation";
    begin
        // Security is typically split equally as both parties benefit equally
        CreateCostAllocation(ConvoyNo,
            CostAllocation."Allocation Type"::Security,
            SecurityCost,
            CostAllocation."Allocation Method"::"Equal Split",
            50, // Thorin 50%
            50); // Bran 50%

        Message('Security costs allocated equally: Thorin=50%%, Bran=50%%');
    end;

    local procedure CreateCostAllocation(ConvoyNo: Code[20]; AllocationType: Option; TotalCost: Decimal; AllocationMethod: Option; ThorinPct: Decimal; BranPct: Decimal)
    var
        CostAllocation: Record "Shared Logistics Cost Allocation";
    begin
        CostAllocation.Init();
        CostAllocation."Convoy No." := ConvoyNo;
        CostAllocation."Allocation Type" := AllocationType;
        CostAllocation."Total Cost" := TotalCost;
        CostAllocation."Allocation Method" := AllocationMethod;
        CostAllocation."Thorin Allocation %" := ThorinPct;
        CostAllocation."Thorin Allocation Amount" := TotalCost * (ThorinPct / 100);
        CostAllocation."Bran Allocation %" := BranPct;
        CostAllocation."Bran Allocation Amount" := TotalCost * (BranPct / 100);
        CostAllocation."Allocation Date" := Today;
        CostAllocation."Posted to G/L" := false;
        CostAllocation.Insert(true);
    end;
}
