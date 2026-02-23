namespace Nubimancy.EnchantRefresh.Authentication;

page 60064 FraudReportCard
{
    ApplicationArea = All;
    Caption = 'Fraud Report';
    PageType = Card;
    AboutTitle = 'Manage a fraud report';
    AboutText = 'Record and investigate fraudulent enchantment activity linked to a rejected or revoked authentication request. Progress the case through investigation stages and issue public awareness notices when fraud is confirmed.';
    SourceTable = FraudReport;
    UsageCategory = None;

    var
        CanIssueNoticeExpr: Boolean;
        CanInvestigateExpr: Boolean;
        CanConfirmExpr: Boolean;
        CanDismissExpr: Boolean;
        StatusStyleExpr: Text;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Fraud Report No."; Rec.FraudReportNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique fraud report number.';
                }
                field("Auth Request No."; Rec.AuthRequestNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rejected or revoked authentication request that is the source of this fraud report.';
                }
                field("Filed Date"; Rec.FiledDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date this fraud report was filed.';
                }
                field("Case Status"; Rec.CaseStatus)
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StatusStyleExpr;
                    ToolTip = 'Specifies the current status of this fraud case.';
                }
            }
            group(FraudDetails)
            {
                Caption = 'Fraud Details';

                field("Fraud Type"; Rec.FraudType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the category of fraud detected (e.g., Counterfeit Enchantment, Forged Provenance, Identity Misrepresentation).';
                }
                field("Submitting Party"; Rec.SubmittingParty)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the party submitting this fraud report.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies a detailed description of the fraudulent activity reported.';
                }
            }
            group(PublicNoticeGroup)
            {
                Caption = 'Public Awareness Notice';

                field("Public Awareness Notice"; Rec.PublicAwarenessNotice)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies whether a public awareness notice has been issued for this fraud case.';
                }
                field("Public Notice Date"; Rec.PublicNoticeDate)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the date the public awareness notice was issued.';
                }
                field("Public Notice Summary"; Rec.PublicNoticeSummary)
                {
                    ApplicationArea = All;
                    Editable = false;
                    MultiLine = true;
                    ToolTip = 'Specifies the public-facing summary text that was issued with the notice.';
                }
            }
            group(NotesGroup)
            {
                Caption = 'Notes';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies internal investigation notes.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(StartInvestigation)
            {
                ApplicationArea = All;
                Caption = 'Start Investigation';
                Enabled = CanInvestigateExpr;
                Image = CheckRulesSyntax;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Marks this fraud report as under active investigation.';

                trigger OnAction()
                begin
                    Rec.CaseStatus := Rec.CaseStatus::UnderInvestigation;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(ConfirmFraud)
            {
                ApplicationArea = All;
                Caption = 'Confirm Fraud';
                Enabled = CanConfirmExpr;
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Confirms that fraud has been established based on the investigation findings.';

                trigger OnAction()
                begin
                    if not Confirm('Confirm fraud finding for report %1? This will advance the case to Confirmed Fraud status.', false, Rec.FraudReportNo) then
                        exit;
                    Rec.CaseStatus := Rec.CaseStatus::ConfirmedFraud;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(DismissCase)
            {
                ApplicationArea = All;
                Caption = 'Dismiss Case';
                Enabled = CanDismissExpr;
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Dismisses this fraud report as unsubstantiated following investigation.';

                trigger OnAction()
                begin
                    if not Confirm('Dismiss fraud report %1? This indicates the report was investigated and not substantiated.', false, Rec.FraudReportNo) then
                        exit;
                    Rec.CaseStatus := Rec.CaseStatus::Dismissed;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(IssuePublicNotice)
            {
                ApplicationArea = All;
                Caption = 'Issue Public Notice';
                Enabled = CanIssueNoticeExpr;
                Image = SendMail;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Issues a public awareness notice to warn the enchantment community about this confirmed fraud case.';

                trigger OnAction()
                var
                    NoticeSummary: Text[500];
                    InputDlgLbl: Label 'Enter the public notice summary text:';
                begin
                    NoticeSummary := CopyStr(Rec.FraudType + ' — ' + CopyStr(Rec.Description, 1, 400), 1, 500);
                    if not Confirm('Issue a public awareness notice for fraud report %1? This action notifies the community and cannot be undone.', false, Rec.FraudReportNo) then
                        exit;
                    Rec.IssuePublicNotice(NoticeSummary);
                    CurrPage.Update(false);
                    Message('Public awareness notice issued for fraud report %1.', Rec.FraudReportNo);
                end;
            }
        }
        area(Navigation)
        {
            action(ViewAuthRequest)
            {
                ApplicationArea = All;
                Caption = 'View Auth Request';
                Image = Document;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = page ExternalAuthRequestCard;
                RunPageLink = RequestNo = field(AuthRequestNo);
                ToolTip = 'Opens the authentication request linked to this fraud report.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdatePageState();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdatePageState();
    end;

    local procedure UpdatePageState()
    begin
        CanInvestigateExpr := Rec.CaseStatus = Rec.CaseStatus::Reported;
        CanConfirmExpr := Rec.CaseStatus = Rec.CaseStatus::UnderInvestigation;
        CanDismissExpr := Rec.CaseStatus in [Rec.CaseStatus::Reported, Rec.CaseStatus::UnderInvestigation];
        CanIssueNoticeExpr := (Rec.CaseStatus = Rec.CaseStatus::ConfirmedFraud) and not Rec.PublicAwarenessNotice;

        case Rec.CaseStatus of
            Rec.CaseStatus::ConfirmedFraud,
            Rec.CaseStatus::PublicNoticeIssued:
                StatusStyleExpr := 'Unfavorable';
            Rec.CaseStatus::UnderInvestigation:
                StatusStyleExpr := 'Attention';
            Rec.CaseStatus::Dismissed:
                StatusStyleExpr := 'Favorable';
            else
                StatusStyleExpr := 'Standard';
        end;
    end;
}
