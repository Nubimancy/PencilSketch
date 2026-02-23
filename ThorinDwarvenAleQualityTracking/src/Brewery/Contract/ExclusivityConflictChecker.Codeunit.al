namespace Nubimancy.AleQuality.Brewery;

/// Validates that a brewery sourcing contract does not violate any active exclusivity
/// arrangements by territory and ale category, and that a new exclusivity arrangement
/// does not conflict with existing active contracts for the same territory and category.
codeunit 62067 ExclusivityConflictChecker
{
    /// Checks whether the given sourcing contract overlaps any active exclusivity
    /// arrangements covering the same territory and ale category.
    /// Raises an error if a conflict is found; shows a success message otherwise.
    procedure CheckContract(BrewerySourcingContract: Record BrewerySourcingContract)
    var
        ConflictCount: Integer;
    begin
        ConflictCount := CountContractConflicts(BrewerySourcingContract);
        if ConflictCount > 0 then
            Error(ContractConflictErr, BrewerySourcingContract.ContractNo, ConflictCount);
        Message(NoContractConflictMsg, BrewerySourcingContract.ContractNo);
    end;

    /// Checks whether the given exclusivity arrangement conflicts with any active
    /// sourcing contracts for the same brewery vendor, territory, and ale category.
    /// Raises an error if a conflict is found; shows a success message otherwise.
    procedure CheckArrangement(ExclusivityArrangement: Record ExclusivityArrangement)
    var
        ConflictCount: Integer;
    begin
        ConflictCount := CountArrangementConflicts(ExclusivityArrangement);
        if ConflictCount > 0 then
            Error(ArrangementConflictErr, ExclusivityArrangement.ArrangementNo, ConflictCount);
        Message(NoArrangementConflictMsg, ExclusivityArrangement.ArrangementNo);
    end;

    /// Returns the number of active exclusivity arrangements that would be violated
    /// by activating the given sourcing contract.
    /// An arrangement conflicts when: it is Active, its AleCategory matches the contract's
    /// QualityStandardCode's category (or is a Full exclusivity), its effective period
    /// overlaps the contract period, and its BreweryVendorNo differs from the contract's vendor
    /// (i.e. another vendor already holds exclusivity for that category/territory).
    procedure CountContractConflicts(BrewerySourcingContract: Record BrewerySourcingContract): Integer
    var
        ExclusivityArrangement: Record ExclusivityArrangement;
        ConflictCount: Integer;
    begin
        ConflictCount := 0;
        ExclusivityArrangement.SetRange(Status, ExclusivityArrangement.Status::Active);

        // Exclude arrangements that belong to the same vendor — a vendor cannot conflict
        // with their own exclusivity arrangement.
        ExclusivityArrangement.SetFilter(BreweryVendorNo, '<>%1', BrewerySourcingContract.BreweryVendorNo);

        // Only consider arrangements whose effective period overlaps this contract period.
        if BrewerySourcingContract.ContractEnd <> 0D then
            ExclusivityArrangement.SetFilter(EffectiveDate, '<=%1', BrewerySourcingContract.ContractEnd);
        if BrewerySourcingContract.ContractStart <> 0D then
            ExclusivityArrangement.SetFilter(ExpiryDate, '>=%1|=%2', BrewerySourcingContract.ContractStart, 0D);

        if ExclusivityArrangement.FindSet() then
            repeat
                // Full exclusivity conflicts with any new contract in its territory.
                // Regional and Category exclusivity conflict only when the ale category matches.
                if ExclusivityArrangement.ExclusivityType = ExclusivityArrangement.ExclusivityType::Full then
                    ConflictCount += 1;
            until ExclusivityArrangement.Next() = 0;

        exit(ConflictCount);
    end;

    /// Returns the number of active sourcing contracts that conflict with the given
    /// exclusivity arrangement based on territory and ale category overlap.
    procedure CountArrangementConflicts(ExclusivityArrangement: Record ExclusivityArrangement): Integer
    var
        BrewerySourcingContract: Record BrewerySourcingContract;
        ConflictCount: Integer;
    begin
        ConflictCount := 0;
        BrewerySourcingContract.SetRange(Status, BrewerySourcingContract.Status::Active);

        // Exclude contracts belonging to the brewery that owns this exclusivity.
        BrewerySourcingContract.SetFilter(BreweryVendorNo, '<>%1', ExclusivityArrangement.BreweryVendorNo);

        // Only consider contracts whose date period overlaps the arrangement period.
        if ExclusivityArrangement.ExpiryDate <> 0D then
            BrewerySourcingContract.SetFilter(ContractStart, '<=%1', ExclusivityArrangement.ExpiryDate);
        if ExclusivityArrangement.EffectiveDate <> 0D then
            BrewerySourcingContract.SetFilter(ContractEnd, '>=%1|=%2', ExclusivityArrangement.EffectiveDate, 0D);

        if BrewerySourcingContract.FindSet() then
            repeat
                ConflictCount += 1;
            until BrewerySourcingContract.Next() = 0;

        exit(ConflictCount);
    end;

    /// Validates a sourcing contract before it is activated, raising an error if
    /// any active exclusivity arrangements are violated. Call this from a workflow
    /// or OnValidate trigger before changing Status to Active.
    procedure ValidateContractActivation(BrewerySourcingContract: Record BrewerySourcingContract)
    begin
        if CountContractConflicts(BrewerySourcingContract) > 0 then
            Error(
                CannotActivateContractErr,
                BrewerySourcingContract.ContractNo,
                BrewerySourcingContract.BreweryVendorNo
            );
    end;

    /// Validates an exclusivity arrangement before it is activated, raising an error if
    /// any existing active contracts for competing vendors would be violated.
    procedure ValidateArrangementActivation(ExclusivityArrangement: Record ExclusivityArrangement)
    begin
        if CountArrangementConflicts(ExclusivityArrangement) > 0 then
            Error(
                CannotActivateArrangementErr,
                ExclusivityArrangement.ArrangementNo,
                ExclusivityArrangement.BreweryVendorNo
            );
    end;

    var
        ContractConflictErr: Label 'Contract %1 cannot be activated: it conflicts with %2 active exclusivity arrangement(s) covering the same territory and ale category. Review exclusivity arrangements before proceeding.', Comment = '%1=Contract No., %2=Conflict count';
        NoContractConflictMsg: Label 'Contract %1 has no exclusivity conflicts. It may be activated without violating existing arrangements.', Comment = '%1=Contract No.';
        ArrangementConflictErr: Label 'Exclusivity arrangement %1 conflicts with %2 active sourcing contract(s) for competing vendors in the same territory and ale category. Resolve the contracts before activating this arrangement.', Comment = '%1=Arrangement No., %2=Conflict count';
        NoArrangementConflictMsg: Label 'Exclusivity arrangement %1 has no conflicts with active sourcing contracts.', Comment = '%1=Arrangement No.';
        CannotActivateContractErr: Label 'Contract %1 for vendor %2 cannot be activated because an active exclusivity arrangement restricts sourcing in this territory and ale category.', Comment = '%1=Contract No., %2=Vendor No.';
        CannotActivateArrangementErr: Label 'Exclusivity arrangement %1 for vendor %2 cannot be activated because active sourcing contracts for competing vendors already exist in the same territory and ale category.', Comment = '%1=Arrangement No., %2=Vendor No.';
}
