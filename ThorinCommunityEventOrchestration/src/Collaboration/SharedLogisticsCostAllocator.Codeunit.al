namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;
using Nubimancy.CommunityEvent.Setup;
using Thorin.EventOrchestration;

codeunit 64001 SharedLogisticsCostAllocator
{
    /// <summary>
    /// Calculates fair cost distribution between Thorin and Bran for shared convoys.
    /// Cost allocation formulas: weight-based, volume-based, distance-based, mode-specific adjustments.
    /// </summary>
    procedure AllocateConvoyCosts(var ConvoySchedule: Record "Shared Convoy Schedule")
    var
        CostAllocation: Record "Shared Logistics Cost Allocation";
        IntEvents: Codeunit IntegrationEvents;
        TotalWeight: Decimal;
        ThorinPercentage: Decimal;
        BranPercentage: Decimal;
        ParticipantCount: Integer;
        IsHandled: Boolean;
        CostErrInfo: ErrorInfo;
        ConvoyNoMustBeSpecifiedErr: Label 'Convoy number must be specified.';
        ConvoyCostMustBeSpecifiedErr: Label 'Total convoy cost must be specified for convoy %1.', Comment = '%1 = Convoy No.';
        TotalCargoWeightZeroErr: Label 'Total cargo weight is zero. Cannot allocate costs.';
        ConvoyCostsAllocatedMsg: Label 'Convoy %1 costs allocated: Thorin=%2%% (%3), Bran=%4%% (%5)', Comment = '%1 = Convoy No., %2 = Thorin Percentage, %3 = Thorin Amount, %4 = Bran Percentage, %5 = Bran Amount';
    begin
        IntEvents.OnBeforeAllocateSharedCosts(ConvoySchedule."Convoy No.", ConvoySchedule."Total Convoy Cost", IsHandled);
        if IsHandled then
            exit;
        if ConvoySchedule."Convoy No." = '' then begin
            CostErrInfo.Title := 'Convoy Number Required';
            CostErrInfo.Message := ConvoyNoMustBeSpecifiedErr;
            CostErrInfo.AddNavigationAction('View Details');
            Error(CostErrInfo);
        end;

        if ConvoySchedule."Total Convoy Cost" = 0 then begin
            CostErrInfo.Title := 'Convoy Cost Required';
            CostErrInfo.Message := StrSubstNo(ConvoyCostMustBeSpecifiedErr, ConvoySchedule."Convoy No.");
            CostErrInfo.AddNavigationAction('View Details');
            CostErrInfo.AddAction('Adjust Allocation', Codeunit::"Shared Logistics Cost Allocator", 'AllocateConvoyCosts');
            Error(CostErrInfo);
        end;

        // Calculate total weight
        TotalWeight := ConvoySchedule."Thorin Weight (lbs)" + ConvoySchedule."Bran Weight (lbs)";

        if TotalWeight = 0 then begin
            CostErrInfo.Title := 'Cargo Weight Required';
            CostErrInfo.Message := TotalCargoWeightZeroErr;
            CostErrInfo.AddNavigationAction('View Details');
            CostErrInfo.AddAction('Adjust Allocation', Codeunit::"Shared Logistics Cost Allocator", 'AllocateConvoyCosts');
            Error(CostErrInfo);
        end;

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

        Message(ConvoyCostsAllocatedMsg,
            ConvoySchedule."Convoy No.",
            Round(ThorinPercentage, 0.01),
            ConvoySchedule."Thorin Cost Allocation",
            Round(BranPercentage, 0.01),
            ConvoySchedule."Bran Cost Allocation");

        ParticipantCount := 2; // Thorin and Bran
        IntEvents.OnAfterAllocateSharedCosts(ConvoySchedule."Convoy No.", ConvoySchedule."Total Convoy Cost", ParticipantCount);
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
        WarehouseErrInfo: ErrorInfo;
        TotalVolumeZeroErr: Label 'Total volume is zero. Cannot allocate warehouse costs.';
        WarehouseCostsAllocatedMsg: Label 'Warehouse costs allocated: Thorin=%1%%, Bran=%2%%', Comment = '%1 = Thorin Percentage, %2 = Bran Percentage';
    begin
        TotalVolume := ThorinVolume + BranVolume;

        if TotalVolume = 0 then begin
            WarehouseErrInfo.Title := 'Warehouse Volume Required';
            WarehouseErrInfo.Message := TotalVolumeZeroErr;
            WarehouseErrInfo.AddNavigationAction('View Details');
            WarehouseErrInfo.AddAction('Adjust Allocation', Codeunit::"Shared Logistics Cost Allocator", 'AllocateWarehouseCosts');
            Error(WarehouseErrInfo);
        end;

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

        Message(WarehouseCostsAllocatedMsg,
            Round(ThorinPercentage, 0.01),
            Round(BranPercentage, 0.01));
    end;

    /// <summary>
    /// Calculates security cost allocation (equal split for shared security).
    /// </summary>
    procedure AllocateSecurityCosts(ConvoyNo: Code[20]; SecurityCost: Decimal)
    var
        CostAllocation: Record "Shared Logistics Cost Allocation";
        SecuritySplitPct: Decimal;
        SecurityCostsAllocatedMsg: Label 'Security costs allocated equally: Thorin=%1%%, Bran=%2%%', Comment = '%1 = Thorin Percentage, %2 = Bran Percentage';
    begin
        // Security is typically split equally as both parties benefit equally
        SecuritySplitPct := GetSecuritySplitPercentage();
        CreateCostAllocation(ConvoyNo,
            CostAllocation."Allocation Type"::Security,
            SecurityCost,
            CostAllocation."Allocation Method"::"Equal Split",
            SecuritySplitPct,
            100 - SecuritySplitPct);

        Message(SecurityCostsAllocatedMsg, SecuritySplitPct, 100 - SecuritySplitPct);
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

    local procedure GetSecuritySplitPercentage(): Decimal
    var
        EventOrchestrationSetup: Record "Event Orchestration Setup";
    begin
        EventOrchestrationSetup.GetRecordOnce();
        exit(EventOrchestrationSetup."Security Split %");
    end;
}
