namespace Nubimancy.CoreFoundation.Trade;

codeunit 80031 "Restriction Approval Mgt"
{
    /// Creates an approval entry for a permit-required trade restriction.
    /// Uses BC native Approval Entry (table 454) for workflow integration.
    procedure CreatePermitApproval(DocumentNo: Code[20]; CountryRegionCode: Code[10]; ItemCategoryCode: Code[20])
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.Init();
        ApprovalEntry."Table ID" := Database::"Sales Header";
        ApprovalEntry."Document No." := DocumentNo;
        ApprovalEntry.Status := ApprovalEntry.Status::Open;
        ApprovalEntry."Sender ID" := CopyStr(UserId(), 1, 50);
        ApprovalEntry."Date-Time Sent for Approval" := CurrentDateTime();
        ApprovalEntry.Insert(true);
    end;

    /// Checks if a permit approval exists and is approved for the given document.
    procedure IsPermitApproved(DocumentNo: Code[20]): Boolean
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.SetRange("Document No.", DocumentNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
        exit(not ApprovalEntry.IsEmpty());
    end;
}
