namespace Nubimancy.TavernNetwork.LimitedEdition;

using Nubimancy.TavernNetwork.TavernProfile;

/// <summary>
/// Processes limited edition allocation waitlist entries for premium customers
/// (Collector and Exclusive tiers) before standard customer queue entries are fulfilled.
///
/// Priority order:
///   1. Exclusive tier, sorted by AllocationPriorityScore descending
///   2. Collector tier, sorted by AllocationPriorityScore descending
///   3. Standard waitlist position order (handled by AllocationManager.ProcessNextInQueue)
///
/// Call RunPriorityAllocationRun for a full allocation with premium-first processing,
/// or ProcessCustomerPriorityAllocations for a single customer's open entries.
/// </summary>
codeunit 63008 PremiumAllocationProcessor
{
    /// <summary>
    /// Runs the full priority allocation pass for a specific allocation.
    /// Processes all active premium customer waitlist entries (Exclusive first, then Collector)
    /// before any standard queue entries, for the given allocation.
    /// </summary>
    procedure RunPriorityAllocationRun(AllocationNo: Code[20])
    var
        Allocation: Record LimitedEditionAllocation;
        AllocMgr: Codeunit AllocationManager;
    begin
        Allocation.Get(AllocationNo);

        if Allocation.Status = Allocation.Status::Closed then
            Error(AllocationClosedErr, AllocationNo);

        if Allocation.RemainingUnits <= 0 then
            Error(NoUnitsRemainingErr, AllocationNo);

        // Phase 1: Exclusive tier, highest priority score first
        ProcessTierForAllocation(AllocationNo, Enum PremiumCustomerTier::Exclusive);

        // Phase 2: Collector tier, highest priority score first
        ProcessTierForAllocation(AllocationNo, Enum PremiumCustomerTier::Collector);

        // Phase 3: Remaining units — caller may invoke AllocationManager.ProcessNextInQueue
        // to continue with standard waitlist positions.
        Message(PriorityRunCompleteMsg, AllocationNo);
    end;

    /// <summary>
    /// Processes all open waitlist entries for a specific premium customer across
    /// all open allocations, fulfilling them immediately regardless of their standard
    /// queue position. Used from the PremiumCustomerProfileCard action.
    /// </summary>
    procedure ProcessCustomerPriorityAllocations(CustomerNo: Code[20])
    var
        Profile: Record PremiumCustomerProfile;
        Waitlist: Record AllocationWaitlist;
        Allocation: Record LimitedEditionAllocation;
        AllocMgr: Codeunit AllocationManager;
        FulfilledCount: Integer;
    begin
        if not Profile.Get(GetProfileNoForCustomer(CustomerNo)) then
            Error(NoPremiumProfileErr, CustomerNo);

        if not Profile.Active then
            Error(ProfileInactiveErr, CustomerNo);

        FulfilledCount := 0;

        Waitlist.SetRange(CustomerNo., CustomerNo);
        Waitlist.SetRange(Fulfilled, false);
        Waitlist.SetCurrentKey(CustomerNo., AllocationNo.);
        if Waitlist.FindSet() then
            repeat
                Allocation.Get(Waitlist.AllocationNo.);
                if (Allocation.Status = Allocation.Status::Open) and (Allocation.RemainingUnits > 0) then begin
                    AllocMgr.FulfilWaitlistEntry(Waitlist.WaitlistNo.);
                    UpdateProfileStats(Profile);
                    FulfilledCount += 1;
                end;
            until Waitlist.Next() = 0;

        if FulfilledCount = 0 then
            Message(NoOpenEntriesMsg, CustomerNo)
        else
            Message(CustomerFulfilledMsg, FulfilledCount, CustomerNo);
    end;

    /// <summary>
    /// Returns TRUE if a customer has an active premium profile (Collector or Exclusive).
    /// Used by other codeunits to check before applying standard queue logic.
    /// </summary>
    procedure IsPremiumCustomer(CustomerNo: Code[20]): Boolean
    var
        Profile: Record PremiumCustomerProfile;
    begin
        Profile.SetRange(CustomerNo., CustomerNo);
        Profile.SetRange(Active, true);
        exit(not Profile.IsEmpty());
    end;

    /// <summary>
    /// Returns the effective priority rank for a customer: Exclusive=200+score, Collector=100+score.
    /// Returns 0 if no active premium profile exists (standard customer).
    /// </summary>
    procedure GetCustomerPriorityRank(CustomerNo: Code[20]): Integer
    var
        Profile: Record PremiumCustomerProfile;
    begin
        Profile.SetRange(CustomerNo., CustomerNo);
        Profile.SetRange(Active, true);
        if Profile.FindFirst() then
            exit(Profile.EffectivePriorityRank());
        exit(0);
    end;

    local procedure ProcessTierForAllocation(AllocationNo: Code[20]; Tier: Enum PremiumCustomerTier)
    var
        Profile: Record PremiumCustomerProfile;
        Waitlist: Record AllocationWaitlist;
        AllocMgr: Codeunit AllocationManager;
        Allocation: Record LimitedEditionAllocation;
    begin
        // Find active premium profiles in this tier, sorted by priority score descending
        Profile.SetRange(Active, true);
        Profile.SetRange(Tier, Tier);
        Profile.SetCurrentKey(Active, Tier, AllocationPriorityScore);
        Profile.Ascending(false); // Highest score first

        if not Profile.FindSet() then
            exit;

        repeat
            // Check allocation still has units
            Allocation.Get(AllocationNo);
            if Allocation.RemainingUnits <= 0 then
                exit;

            // Find this customer's open waitlist entry for this allocation
            Waitlist.SetRange(AllocationNo., AllocationNo);
            Waitlist.SetRange(CustomerNo., Profile.CustomerNo.);
            Waitlist.SetRange(Fulfilled, false);
            if Waitlist.FindFirst() then begin
                AllocMgr.FulfilWaitlistEntry(Waitlist.WaitlistNo.);
                UpdateProfileStatsForCustomer(Profile.CustomerNo.);
            end;
        until Profile.Next() = 0;
    end;

    local procedure GetProfileNoForCustomer(CustomerNo: Code[20]): Code[20]
    var
        Profile: Record PremiumCustomerProfile;
    begin
        Profile.SetRange(CustomerNo., CustomerNo);
        Profile.SetRange(Active, true);
        if Profile.FindFirst() then
            exit(Profile.ProfileNo.);
        exit('');
    end;

    local procedure UpdateProfileStats(var Profile: Record PremiumCustomerProfile)
    begin
        Profile.TotalAllocationsReceived += 1;
        Profile.LastAllocationDate := Today();
        Profile.Modify(true);
    end;

    local procedure UpdateProfileStatsForCustomer(CustomerNo: Code[20])
    var
        Profile: Record PremiumCustomerProfile;
    begin
        Profile.SetRange(CustomerNo., CustomerNo);
        Profile.SetRange(Active, true);
        if Profile.FindFirst() then begin
            Profile.TotalAllocationsReceived += 1;
            Profile.LastAllocationDate := Today();
            Profile.Modify(true);
        end;
    end;

    var
        AllocationClosedErr: Label 'Allocation %1 is closed and cannot be processed.', Comment = '%1 = Allocation No.';
        NoUnitsRemainingErr: Label 'Allocation %1 has no remaining units available for priority processing.', Comment = '%1 = Allocation No.';
        NoPremiumProfileErr: Label 'No active premium customer profile found for customer %1.', Comment = '%1 = Customer No.';
        ProfileInactiveErr: Label 'The premium customer profile for customer %1 is inactive and cannot be used for priority allocation.', Comment = '%1 = Customer No.';
        NoOpenEntriesMsg: Label 'No open waitlist entries found for premium customer %1.', Comment = '%1 = Customer No.';
        CustomerFulfilledMsg: Label '%1 waitlist entry(ies) fulfilled for premium customer %2.', Comment = '%1 = Count, %2 = Customer No.';
        PriorityRunCompleteMsg: Label 'Priority allocation run complete for allocation %1. Exclusive and Collector tier customers have been processed. Run standard queue processing for any remaining units.', Comment = '%1 = Allocation No.';
}
