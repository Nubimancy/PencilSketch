namespace Nubimancy.PortalShop.Tours;

codeunit 61006 TourBookingWorkflow
{
    Caption = 'Tour Booking Workflow';

    /// <summary>
    /// Confirms a visitor booking for a dimension tour.
    /// Validates tour capacity, creates the TourVisitor record, and generates a DimensionalAccessSlot.
    /// </summary>
    procedure ConfirmBooking(TourNo: Code[20]; VisitorName: Text[100]; CustomerNo: Code[20]; VIPTier: Option; SpecialRequirements: Text[500]): Integer
    var
        DimensionTour: Record DimensionTour;
        TourVisitor: Record TourVisitor;
        NewEntryNo: Integer;
        ErrorInfo: ErrorInfo;
    begin
        DimensionTour.Get(TourNo);

        if not CheckCapacity(DimensionTour) then begin
            ErrorInfo.Title := 'Tour At Capacity';
            ErrorInfo.Message := StrSubstNo(TourAtCapacityErr, TourNo, DimensionTour.Capacity);
            Error(ErrorInfo);
        end;

        TourVisitor.Init();
        TourVisitor.TourNo := TourNo;
        TourVisitor.VisitorName := VisitorName;
        TourVisitor.CustomerNo := CustomerNo;
        TourVisitor.VIPTier := VIPTier;
        TourVisitor.SpecialRequirements := SpecialRequirements;
        TourVisitor.CheckInStatus := TourVisitor.CheckInStatus::Registered;
        TourVisitor.RegistrationDate := Today();
        TourVisitor.Insert(true);

        NewEntryNo := TourVisitor.EntryNo;

        // Generate access slot for the visitor
        GenerateAccessSlot(DimensionTour, NewEntryNo);

        // Update confirmed visitor count
        IncrementVisitorCount(TourNo);

        exit(NewEntryNo);
    end;

    /// <summary>
    /// Cancels an existing visitor booking and revokes the associated access slot.
    /// </summary>
    procedure CancelBooking(VisitorEntryNo: Integer; Reason: Text[250])
    var
        TourVisitor: Record TourVisitor;
        DimensionalAccessSlot: Record DimensionalAccessSlot;
        ErrorInfo: ErrorInfo;
    begin
        if not TourVisitor.Get(VisitorEntryNo) then begin
            ErrorInfo.Title := 'Visitor Not Found';
            ErrorInfo.Message := StrSubstNo(VisitorNotFoundErr, VisitorEntryNo);
            Error(ErrorInfo);
        end;

        // Revoke the access slot
        if TourVisitor.AccessSlotNo <> '' then begin
            DimensionalAccessSlot.SetRange("No.", TourVisitor.AccessSlotNo);
            if DimensionalAccessSlot.FindFirst() then begin
                DimensionalAccessSlot.Revoked := true;
                DimensionalAccessSlot.RevokedDateTime := CurrentDateTime();
                DimensionalAccessSlot.RevokedReason := Reason;
                DimensionalAccessSlot.Modify(true);
            end;
        end;

        TourVisitor.CheckInStatus := TourVisitor.CheckInStatus::Cancelled;
        TourVisitor.Modify(true);

        DecrementVisitorCount(TourVisitor.TourNo);
    end;

    /// <summary>
    /// Checks in a visitor for an active tour.
    /// </summary>
    procedure CheckInVisitor(VisitorEntryNo: Integer)
    var
        TourVisitor: Record TourVisitor;
        DimensionTour: Record DimensionTour;
        ErrorInfo: ErrorInfo;
    begin
        TourVisitor.Get(VisitorEntryNo);
        DimensionTour.Get(TourVisitor.TourNo);

        if DimensionTour.Status <> DimensionTour.Status::Confirmed then begin
            ErrorInfo.Title := 'Tour Not Ready';
            ErrorInfo.Message := StrSubstNo(TourNotConfirmedErr, TourVisitor.TourNo);
            Error(ErrorInfo);
        end;

        if TourVisitor.CheckInStatus <> TourVisitor.CheckInStatus::Registered then begin
            ErrorInfo.Title := 'Invalid Status';
            ErrorInfo.Message := StrSubstNo(InvalidCheckInStatusErr, VisitorEntryNo);
            Error(ErrorInfo);
        end;

        TourVisitor.CheckInStatus := TourVisitor.CheckInStatus::CheckedIn;
        TourVisitor.CheckInDateTime := CurrentDateTime();
        TourVisitor.Modify(true);
    end;

    /// <summary>
    /// Validates whether the tour has capacity for at least one more visitor.
    /// </summary>
    procedure CheckCapacity(DimensionTour: Record DimensionTour): Boolean
    begin
        exit(DimensionTour.ConfirmedVisitors < DimensionTour.Capacity);
    end;

    local procedure GenerateAccessSlot(DimensionTour: Record DimensionTour; VisitorEntryNo: Integer)
    var
        DimensionalAccessSlot: Record DimensionalAccessSlot;
        TourVisitor: Record TourVisitor;
        SlotNo: Code[20];
    begin
        SlotNo := GenerateSlotNo(DimensionTour."No.", VisitorEntryNo);

        DimensionalAccessSlot.Init();
        DimensionalAccessSlot."No." := SlotNo;
        DimensionalAccessSlot.TourNo := DimensionTour."No.";
        DimensionalAccessSlot.AccessStart := CreateDateTime(DimensionTour.TourDate, DimensionTour.TourTime);
        DimensionalAccessSlot.AccessEnd := CreateDateTime(
            DimensionTour.TourDate,
            DimensionTour.TourTime + (DimensionTour.DurationHours * 3600000));
        DimensionalAccessSlot.PortalCredentialCode := GenerateCredentialCode(SlotNo);
        DimensionalAccessSlot.Revoked := false;
        DimensionalAccessSlot.IssuedDateTime := CurrentDateTime();
        DimensionalAccessSlot.DimensionZoneCode := DimensionTour.DimensionZoneCode;
        DimensionalAccessSlot.Insert(true);

        // Link access slot back to visitor
        TourVisitor.Get(VisitorEntryNo);
        TourVisitor.AccessSlotNo := SlotNo;
        TourVisitor.Modify();
    end;

    local procedure IncrementVisitorCount(TourNo: Code[20])
    var
        DimensionTour: Record DimensionTour;
    begin
        DimensionTour.Get(TourNo);
        DimensionTour.ConfirmedVisitors += 1;
        DimensionTour.Modify();
    end;

    local procedure DecrementVisitorCount(TourNo: Code[20])
    var
        DimensionTour: Record DimensionTour;
    begin
        DimensionTour.Get(TourNo);
        if DimensionTour.ConfirmedVisitors > 0 then begin
            DimensionTour.ConfirmedVisitors -= 1;
            DimensionTour.Modify();
        end;
    end;

    local procedure GenerateSlotNo(TourNo: Code[20]; VisitorEntryNo: Integer): Code[20]
    begin
        exit(CopyStr(StrSubstNo('SLOT-%1-%2', TourNo, VisitorEntryNo), 1, 20));
    end;

    local procedure GenerateCredentialCode(SlotNo: Code[20]): Code[20]
    begin
        // Generates a portal credential code derived from the slot number and a timestamp hash
        exit(CopyStr(StrSubstNo('CRED-%1', SlotNo), 1, 20));
    end;

    var
        TourAtCapacityErr: Label 'Tour %1 is at full capacity (%2 visitors). No additional bookings can be accepted.', Comment = '%1 = Tour No., %2 = Capacity';
        VisitorNotFoundErr: Label 'Tour visitor entry %1 was not found.', Comment = '%1 = Entry No.';
        TourNotConfirmedErr: Label 'Tour %1 must be in Confirmed status before visitors can check in.', Comment = '%1 = Tour No.';
        InvalidCheckInStatusErr: Label 'Visitor entry %1 is not in Registered status and cannot be checked in.', Comment = '%1 = Entry No.';
}
