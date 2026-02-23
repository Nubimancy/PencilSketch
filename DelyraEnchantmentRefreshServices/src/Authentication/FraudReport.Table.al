namespace Nubimancy.EnchantRefresh.Authentication;

table 60034 FraudReport
{
    Caption = 'Fraud Report';
    DataClassification = CustomerContent;
    DrillDownPageId = FraudReportCard;
    LookupPageId = FraudReportList;

    fields
    {
        field(1; FraudReportNo; Code[20])
        {
            Caption = 'Fraud Report No.';
            ToolTip = 'Specifies the unique number for this fraud report.';
        }
        field(2; AuthRequestNo; Code[20])
        {
            Caption = 'Auth Request No.';
            DataClassification = CustomerContent;
            TableRelation = ExternalAuthRequest.RequestNo;
            ToolTip = 'Specifies the authentication request linked to this fraud report. Must be a failed or rejected request.';

            trigger OnValidate()
            var
                AuthRequest: Record ExternalAuthRequest;
                NotRejectedErr: Label 'Fraud reports can only be linked to Rejected or Revoked authentication requests. Request %1 has status %2.', Comment = '%1 = Request No., %2 = Status';
            begin
                if Rec.AuthRequestNo = '' then
                    exit;
                AuthRequest.Get(Rec.AuthRequestNo);
                if not (AuthRequest.Status in [AuthRequest.Status::Rejected, AuthRequest.Status::Revoked]) then
                    Error(NotRejectedErr, AuthRequest.RequestNo, Format(AuthRequest.Status));
            end;
        }
        field(10; FraudType; Text[100])
        {
            Caption = 'Fraud Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the category of fraud detected (e.g., Counterfeit Enchantment, Forged Provenance, Identity Misrepresentation).';
        }
        field(11; Description; Text[2048])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies a detailed description of the fraudulent activity reported.';
        }
        field(20; SubmittingParty; Text[100])
        {
            Caption = 'Submitting Party';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the name of the party submitting this fraud report.';
        }
        field(21; FiledDate; Date)
        {
            Caption = 'Filed Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date this fraud report was filed.';
        }
        field(30; CaseStatus; Enum FraudCaseStatus)
        {
            Caption = 'Case Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current status of this fraud case.';
        }
        field(40; PublicAwarenessNotice; Boolean)
        {
            Caption = 'Public Awareness Notice';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether a public awareness notice has been issued or is required for this fraud case. When set, indicates the community should be notified of this fraudulent activity.';
        }
        field(41; PublicNoticeDate; Date)
        {
            Caption = 'Public Notice Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date the public awareness notice was issued.';
        }
        field(42; PublicNoticeSummary; Text[500])
        {
            Caption = 'Public Notice Summary';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies a brief public-facing summary of the fraud notice. This text may be shared with clients and the broader enchantment community.';
        }
        field(50; Notes; Text[2048])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies any internal notes or observations recorded during investigation.';
        }
    }

    keys
    {
        key(PK; FraudReportNo)
        {
            Clustered = true;
        }
        key(AuthRequestKey; AuthRequestNo)
        {
        }
        key(StatusKey; CaseStatus, FiledDate)
        {
        }
        key(PublicNoticeKey; PublicAwarenessNotice, CaseStatus)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; FraudReportNo, FraudType, CaseStatus, FiledDate)
        {
        }
        fieldgroup(Brick; FraudReportNo, FraudType, CaseStatus, PublicAwarenessNotice)
        {
        }
    }

    /// Issues a public awareness notice for this fraud case and advances status to PublicNoticeIssued.
    procedure IssuePublicNotice(NoticeSummary: Text[500])
    var
        AlreadyIssuedErr: Label 'A public awareness notice has already been issued for fraud report %1.', Comment = '%1 = Fraud Report No.';
        NotConfirmedErr: Label 'A public awareness notice can only be issued for confirmed fraud cases. Current status is %1.', Comment = '%1 = Case Status';
    begin
        if Rec.CaseStatus <> Rec.CaseStatus::ConfirmedFraud then
            Error(NotConfirmedErr, Format(Rec.CaseStatus));
        if Rec.PublicAwarenessNotice then
            Error(AlreadyIssuedErr, Rec.FraudReportNo);

        Rec.PublicAwarenessNotice := true;
        Rec.PublicNoticeDate := Today();
        Rec.PublicNoticeSummary := NoticeSummary;
        Rec.CaseStatus := Rec.CaseStatus::PublicNoticeIssued;
        Rec.Modify(true);
    end;
}
