namespace Nubimancy.TavernNetwork.LimitedEdition;

/// <summary>
/// Handles allocation reservations, waitlist position management, and fulfilment notifications
/// for limited edition ales in the Tavern Network.
/// </summary>
codeunit 63006 AllocationManager
{
    /// <summary>
    /// Adds a customer to the waitlist for a limited edition allocation.
    /// Automatically assigns the next available waitlist position.
    /// </summary>
    procedure AddToWaitlist(AllocationNo: Code[20]; CustomerNo: Code[20]; RequestedQty: Integer): Code[20]
    var
        Allocation: Record LimitedEditionAllocation;
        Waitlist: Record AllocationWaitlist;
        WaitlistNo: Code[20];
    begin
        Allocation.Get(AllocationNo);

        if Allocation.Status = Allocation.Status::Closed then
            Error(AllocationClosedErr, AllocationNo);

        // Prevent duplicate entries per customer per allocation
        Waitlist.SetRange(AllocationNo., AllocationNo);
        Waitlist.SetRange(CustomerNo., CustomerNo);
        Waitlist.SetRange(Fulfilled, false);
        if not Waitlist.IsEmpty() then
            Error(DuplicateWaitlistErr, CustomerNo, AllocationNo);

        WaitlistNo := GenerateWaitlistNo();

        Waitlist.Init();
        Waitlist.WaitlistNo. := WaitlistNo;
        Waitlist.AllocationNo. := AllocationNo;
        Waitlist.CustomerNo. := CustomerNo;
        Waitlist.RequestedQuantity := RequestedQty;
        Waitlist.RequestDate := Today();
        Waitlist.Position := GetNextPosition(AllocationNo);
        Waitlist.Fulfilled := false;
        Waitlist.NotificationSent := false;
        Waitlist.Insert(true);

        exit(WaitlistNo);
    end;

    /// <summary>
    /// Attempts to fulfil a waitlist entry, reducing the allocation's available units.
    /// Partial fulfilment is supported when remaining units are less than the requested quantity.
    /// </summary>
    procedure FulfilWaitlistEntry(WaitlistNo: Code[20])
    var
        Waitlist: Record AllocationWaitlist;
        Allocation: Record LimitedEditionAllocation;
        RemainingUnits: Integer;
        FulfilQty: Integer;
    begin
        Waitlist.Get(WaitlistNo);

        if Waitlist.Fulfilled then
            Error(AlreadyFulfilledErr, WaitlistNo);

        Allocation.Get(Waitlist.AllocationNo.);

        RemainingUnits := Allocation.TotalUnits - Allocation.AllocatedUnits;
        if RemainingUnits <= 0 then
            Error(NoUnitsRemainingErr, Allocation.AllocationNo., Allocation.AleTypeCode);

        FulfilQty := Waitlist.RequestedQuantity;
        if FulfilQty > RemainingUnits then
            FulfilQty := RemainingUnits; // Partial fulfilment

        // Update allocation
        Allocation.AllocatedUnits += FulfilQty;
        if Allocation.AllocatedUnits >= Allocation.TotalUnits then
            Allocation.Status := Allocation.Status::FullyAllocated;
        Allocation.Modify(true);

        // Update waitlist entry
        Waitlist.Fulfilled := true;
        Waitlist.FulfilledQuantity := FulfilQty;
        Waitlist.FulfilledDate := Today();
        Waitlist.NotificationSent := true;
        Waitlist.Modify(true);

        Message(FulfilmentMsg, WaitlistNo, FulfilQty, Waitlist.AllocationNo.);
    end;

    /// <summary>
    /// Processes the next unfulfilled waitlist entry for an allocation, working through
    /// the queue by position order.
    /// </summary>
    procedure ProcessNextInQueue(AllocationNo: Code[20])
    var
        Waitlist: Record AllocationWaitlist;
    begin
        Waitlist.SetRange(AllocationNo., AllocationNo);
        Waitlist.SetRange(Fulfilled, false);
        Waitlist.SetCurrentKey(AllocationNo., Position);
        if Waitlist.FindFirst() then
            FulfilWaitlistEntry(Waitlist.WaitlistNo.);
    end;

    /// <summary>
    /// Reorders waitlist positions after a cancellation or insertion,
    /// ensuring positions are sequential starting at 1.
    /// </summary>
    procedure ResequenceWaitlist(AllocationNo: Code[20])
    var
        Waitlist: Record AllocationWaitlist;
        NewPosition: Integer;
    begin
        Waitlist.SetRange(AllocationNo., AllocationNo);
        Waitlist.SetRange(Fulfilled, false);
        Waitlist.SetCurrentKey(AllocationNo., Position);
        NewPosition := 1;
        if Waitlist.FindSet(true) then
            repeat
                if Waitlist.Position <> NewPosition then begin
                    Waitlist.Position := NewPosition;
                    Waitlist.Modify(true);
                end;
                NewPosition += 1;
            until Waitlist.Next() = 0;
    end;

    /// <summary>
    /// Removes a waitlist entry and resequences remaining positions.
    /// </summary>
    procedure RemoveFromWaitlist(WaitlistNo: Code[20])
    var
        Waitlist: Record AllocationWaitlist;
        AllocationNo: Code[20];
    begin
        Waitlist.Get(WaitlistNo);
        if Waitlist.Fulfilled then
            Error(CannotRemoveFulfilledErr, WaitlistNo);

        AllocationNo := Waitlist.AllocationNo.;
        Waitlist.Delete(true);
        ResequenceWaitlist(AllocationNo);
    end;

    /// <summary>
    /// Opens an allocation for customer requests.
    /// </summary>
    procedure OpenAllocation(AllocationNo: Code[20])
    var
        Allocation: Record LimitedEditionAllocation;
    begin
        Allocation.Get(AllocationNo);
        if Allocation.Status <> Allocation.Status::Planned then
            Error(CannotOpenErr, AllocationNo, Allocation.Status);
        Allocation.Status := Allocation.Status::Open;
        Allocation.Modify(true);
    end;

    /// <summary>
    /// Closes an allocation, preventing further waitlist registrations.
    /// </summary>
    procedure CloseAllocation(AllocationNo: Code[20])
    var
        Allocation: Record LimitedEditionAllocation;
    begin
        Allocation.Get(AllocationNo);
        Allocation.Status := Allocation.Status::Closed;
        Allocation.Modify(true);
    end;

    local procedure GetNextPosition(AllocationNo: Code[20]): Integer
    var
        Waitlist: Record AllocationWaitlist;
    begin
        Waitlist.SetRange(AllocationNo., AllocationNo);
        Waitlist.SetRange(Fulfilled, false);
        exit(Waitlist.Count() + 1);
    end;

    local procedure GenerateWaitlistNo(): Code[20]
    var
        Waitlist: Record AllocationWaitlist;
        Prefix: Code[4];
    begin
        Prefix := 'AWL-';
        Waitlist.SetFilter(WaitlistNo., Prefix + '*');
        exit(CopyStr(Prefix + Format(Waitlist.Count() + 1, 0, '<Integer>'), 1, 20));
    end;

    var
        AllocationClosedErr: Label 'Allocation %1 is closed and no longer accepting waitlist requests.', Comment = '%1 = Allocation No.';
        DuplicateWaitlistErr: Label 'Customer %1 already has an open waitlist entry for allocation %2.', Comment = '%1 = Customer No., %2 = Allocation No.';
        AlreadyFulfilledErr: Label 'Waitlist entry %1 has already been fulfilled.', Comment = '%1 = Waitlist No.';
        NoUnitsRemainingErr: Label 'Allocation %1 for ale %2 has no remaining units available for fulfilment.', Comment = '%1 = Allocation No., %2 = Ale Type Code';
        FulfilmentMsg: Label 'Waitlist entry %1 fulfilled with %2 unit(s) from allocation %3.', Comment = '%1 = Waitlist No., %2 = Qty, %3 = Allocation No.';
        CannotRemoveFulfilledErr: Label 'Waitlist entry %1 has been fulfilled and cannot be removed.', Comment = '%1 = Waitlist No.';
        CannotOpenErr: Label 'Allocation %1 cannot be opened because its current status is %2. Only Planned allocations can be opened.', Comment = '%1 = Allocation No., %2 = Current Status';
}
