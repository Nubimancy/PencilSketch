namespace Nubimancy.MultiPlanar.Sourcing;

codeunit 59007 VendorOnboardingWorkflow
{
    /// <summary>
    /// Manages the lifecycle of rare material vendor evaluation and onboarding.
    /// Vendors start as Prospects, move through evaluation, and become Approved
    /// before they can supply materials for enchanting production.
    ///
    /// Status flow:
    ///   Prospect → UnderEvaluation → Approved
    ///                             ↘ Rejected
    ///   Approved → Suspended → Approved (reinstatement)
    /// </summary>

    /// <summary>
    /// Advances a Prospect vendor into the formal evaluation phase.
    /// Evaluation involves reviewing ethical sourcing credentials, reliability history,
    /// and material quality samples.
    /// </summary>
    procedure BeginEvaluation(VendorNo: Code[20])
    var
        Vendor: Record RareMaterialVendor;
    begin
        Vendor.Get(VendorNo);
        if Vendor.Status <> VendorStatus::Prospect then
            Error(WrongStatusForEvaluationErr, VendorNo, Vendor.Status);

        Vendor.Status := VendorStatus::UnderEvaluation;
        Vendor.Modify(true);

        Message(EvaluationStartedMsg, VendorNo);
    end;

    /// <summary>
    /// Approves an evaluated vendor. Sets the onboarding date and optionally links
    /// to a BC Vendor record for purchasing integration.
    /// Only vendors with ethical sourcing certification can be approved.
    /// </summary>
    procedure ApproveVendor(VendorNo: Code[20]; BCVendorNo: Code[20])
    var
        Vendor: Record RareMaterialVendor;
    begin
        Vendor.Get(VendorNo);
        if Vendor.Status <> VendorStatus::UnderEvaluation then
            Error(WrongStatusForApprovalErr, VendorNo, Vendor.Status);

        if not Vendor.EthicalSourcingCertified then
            Error(EthicalCertRequiredErr, VendorNo);

        Vendor.Status := VendorStatus::Approved;
        Vendor.OnboardingDate := Today();
        Vendor.LastReviewDate := Today();
        if BCVendorNo <> '' then
            Vendor.BCVendorNo := BCVendorNo;
        Vendor.Modify(true);

        Message(ApprovalConfirmedMsg, VendorNo);
    end;

    /// <summary>
    /// Rejects a vendor after evaluation. A rejection reason should be recorded in the
    /// vendor Notes field before calling this procedure.
    /// </summary>
    procedure RejectVendor(VendorNo: Code[20])
    var
        Vendor: Record RareMaterialVendor;
    begin
        Vendor.Get(VendorNo);
        if not (Vendor.Status in [VendorStatus::Prospect, VendorStatus::UnderEvaluation]) then
            Error(CannotRejectErr, VendorNo, Vendor.Status);

        Vendor.Status := VendorStatus::Rejected;
        Vendor.Modify(true);

        Message(RejectionConfirmedMsg, VendorNo);
    end;

    /// <summary>
    /// Suspends an approved vendor (e.g., ethical sourcing violation, quality failure).
    /// Suspended vendors cannot be assigned to new procurement requests.
    /// </summary>
    procedure SuspendVendor(VendorNo: Code[20])
    var
        Vendor: Record RareMaterialVendor;
    begin
        Vendor.Get(VendorNo);
        if Vendor.Status <> VendorStatus::Approved then
            Error(CannotSuspendErr, VendorNo, Vendor.Status);

        Vendor.Status := VendorStatus::Suspended;
        Vendor.Modify(true);

        Message(SuspensionConfirmedMsg, VendorNo);
    end;

    /// <summary>
    /// Reinstates a suspended vendor back to Approved after remediation review.
    /// Updates the last review date.
    /// </summary>
    procedure ReinstateVendor(VendorNo: Code[20])
    var
        Vendor: Record RareMaterialVendor;
    begin
        Vendor.Get(VendorNo);
        if Vendor.Status <> VendorStatus::Suspended then
            Error(CannotReinstateErr, VendorNo);

        Vendor.Status := VendorStatus::Approved;
        Vendor.LastReviewDate := Today();
        Vendor.Modify(true);

        Message(ReinstateConfirmedMsg, VendorNo);
    end;

    /// <summary>
    /// Fulfils a procurement request by confirming the vendor has supplied the material.
    /// The request must have an identified vendor in Approved status.
    /// </summary>
    procedure FulfilRequest(RequestNo: Code[20])
    var
        Request: Record ProcurementRequest;
        Vendor: Record RareMaterialVendor;
    begin
        Request.Get(RequestNo);
        if not (Request.Status in [Request.Status::VendorIdentified, Request.Status::UnderNegotiation]) then
            Error(CannotFulfilErr, RequestNo, Request.Status);

        if Request.CandidateVendorNo = '' then
            Error(NoVendorOnRequestErr, RequestNo);

        Vendor.Get(Request.CandidateVendorNo);
        if Vendor.Status <> VendorStatus::Approved then
            Error(VendorNotApprovedErr, Request.CandidateVendorNo);

        Request.Status := ProcurementRequestStatus::Fulfilled;
        Request.Modify(true);

        Message(RequestFulfilledMsg, RequestNo, Request.CandidateVendorNo);
    end;

    /// <summary>
    /// Cancels an open procurement request that is no longer needed.
    /// </summary>
    procedure CancelRequest(RequestNo: Code[20])
    var
        Request: Record ProcurementRequest;
    begin
        Request.Get(RequestNo);
        if Request.Status in [Request.Status::Fulfilled, Request.Status::Cancelled] then
            Error(CannotCancelErr, RequestNo, Request.Status);

        Request.Status := ProcurementRequestStatus::Cancelled;
        Request.Modify(true);
    end;

    var
        WrongStatusForEvaluationErr: Label 'Vendor %1 cannot begin evaluation because its status is %2. Only Prospect vendors can enter evaluation.', Comment = '%1 = Vendor No., %2 = Status';
        WrongStatusForApprovalErr: Label 'Vendor %1 cannot be approved because its status is %2. Only vendors Under Evaluation can be approved.', Comment = '%1 = Vendor No., %2 = Status';
        EthicalCertRequiredErr: Label 'Vendor %1 does not hold an ethical sourcing certification. Ethical certification is required before approval.', Comment = '%1 = Vendor No.';
        CannotRejectErr: Label 'Vendor %1 cannot be rejected because its status is %2. Only Prospect or Under Evaluation vendors can be rejected.', Comment = '%1 = Vendor No., %2 = Status';
        CannotSuspendErr: Label 'Vendor %1 cannot be suspended because its status is %2. Only Approved vendors can be suspended.', Comment = '%1 = Vendor No., %2 = Status';
        CannotReinstateErr: Label 'Vendor %1 cannot be reinstated because it is not Suspended.', Comment = '%1 = Vendor No.';
        CannotFulfilErr: Label 'Procurement request %1 cannot be fulfilled because its status is %2.', Comment = '%1 = Request No., %2 = Status';
        CannotCancelErr: Label 'Procurement request %1 cannot be cancelled because its status is %2.', Comment = '%1 = Request No., %2 = Status';
        NoVendorOnRequestErr: Label 'Procurement request %1 has no candidate vendor assigned. Identify a vendor before fulfilling.', Comment = '%1 = Request No.';
        VendorNotApprovedErr: Label 'Vendor %1 is not Approved. Only Approved vendors can supply materials for a fulfilled request.', Comment = '%1 = Vendor No.';
        EvaluationStartedMsg: Label 'Vendor %1 has entered the evaluation phase. Review ethical sourcing credentials and material samples.', Comment = '%1 = Vendor No.';
        ApprovalConfirmedMsg: Label 'Vendor %1 has been approved and onboarded as an exotic material supplier.', Comment = '%1 = Vendor No.';
        RejectionConfirmedMsg: Label 'Vendor %1 has been rejected. Record rejection reasons in the vendor Notes field for audit purposes.', Comment = '%1 = Vendor No.';
        SuspensionConfirmedMsg: Label 'Vendor %1 has been suspended. No new procurement requests can be assigned until reinstated.', Comment = '%1 = Vendor No.';
        ReinstateConfirmedMsg: Label 'Vendor %1 has been reinstated to Approved status.', Comment = '%1 = Vendor No.';
        RequestFulfilledMsg: Label 'Procurement request %1 fulfilled by vendor %2.', Comment = '%1 = Request No., %2 = Vendor No.';
}
