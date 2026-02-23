namespace Nubimancy.EnchantRefresh.Authentication;

page 60066 ExpertWitnessCaseCard
{
    ApplicationArea = All;
    Caption = 'Expert Witness Case';
    PageType = Card;
    AboutTitle = 'Manage an expert witness engagement';
    AboutText = 'Manage Delyra''s expert witness work for enchantment disputes. Track the items under dispute, link authentication requests as evidence, record testimony preparation progress, and manage fee billing for the engagement.';
    SourceTable = ExpertWitnessCase;
    UsageCategory = None;

    var
        CanInPreparationExpr: Boolean;
        CanSubmitStatementExpr: Boolean;
        CanGiveTestimonyExpr: Boolean;
        CanCloseCaseExpr: Boolean;
        CanInvoiceExpr: Boolean;
        StatusStyleExpr: Text;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Case No."; Rec.CaseNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique expert witness case number.';
                }
                field("Dispute Reference"; Rec.DisputeReference)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the external legal or regulatory dispute reference number.';
                }
                field("Requesting Party"; Rec.RequestingParty)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the legal representative, guild tribunal, or regulatory body requesting expert testimony.';
                }
                field("Case Date"; Rec.CaseDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date this expert witness case was opened.';
                }
                field("Closed Date"; Rec.ClosedDate)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the date this expert witness case was closed.';
                }
                field("Testimony Status"; Rec.TestimonyStatus)
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StatusStyleExpr;
                    ToolTip = 'Specifies the current stage of testimony preparation and delivery.';
                }
            }
            group(FeeTracking)
            {
                Caption = 'Fee Tracking';

                field("Agreed Fee"; Rec.AgreedFee)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fee agreed for Delyra''s expert witness services on this case.';
                }
                field(Invoiced; Rec.Invoiced)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies whether the agreed fee has been invoiced to the requesting party.';
                }
                field("Invoiced Date"; Rec.InvoicedDate)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the date the invoice was raised.';
                }
            }
            group(CaseSummaryGroup)
            {
                Caption = 'Case Summary';

                field("Case Summary"; Rec.CaseSummary)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies a summary of the dispute and the enchantment questions under examination.';
                }
            }
            group(NotesGroup)
            {
                Caption = 'Notes';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies working notes for this expert witness engagement.';
                }
            }
            part(CaseItems; ExpertWitnessCaseItems)
            {
                ApplicationArea = All;
                Caption = 'Items Under Dispute';
                SubPageLink = CaseNo = field(CaseNo);
            }
        }
        area(FactBoxes)
        {
            group(FeeSummaryFactBox)
            {
                Caption = 'Fee Summary';

                field(AgreedFeeFactBox; Rec.AgreedFee)
                {
                    ApplicationArea = All;
                    Caption = 'Agreed Fee';
                    Editable = false;
                    ToolTip = 'Specifies the agreed expert witness fee.';
                }
                field(InvoicedFactBox; Rec.Invoiced)
                {
                    ApplicationArea = All;
                    Caption = 'Invoiced';
                    Editable = false;
                    ToolTip = 'Specifies whether the fee has been invoiced.';
                }
            }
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
            action(BeginPreparation)
            {
                ApplicationArea = All;
                Caption = 'Begin Preparation';
                Enabled = CanInPreparationExpr;
                Image = CheckRulesSyntax;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Marks testimony preparation as actively in progress.';

                trigger OnAction()
                begin
                    Rec.TestimonyStatus := Rec.TestimonyStatus::InPreparation;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(SubmitStatement)
            {
                ApplicationArea = All;
                Caption = 'Submit Statement';
                Enabled = CanSubmitStatementExpr;
                Image = SendMail;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Records that a written expert statement has been formally submitted to the requesting party.';

                trigger OnAction()
                begin
                    Rec.TestimonyStatus := Rec.TestimonyStatus::StatementSubmitted;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(RecordTestimonyGiven)
            {
                ApplicationArea = All;
                Caption = 'Record Testimony Given';
                Enabled = CanGiveTestimonyExpr;
                Image = Approval;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Records that live testimony has been given before the tribunal, court, or arbitration panel.';

                trigger OnAction()
                begin
                    Rec.TestimonyStatus := Rec.TestimonyStatus::TestimonyGiven;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(CloseCase)
            {
                ApplicationArea = All;
                Caption = 'Close Case';
                Enabled = CanCloseCaseExpr;
                Image = Close;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Closes this expert witness case. Requires that testimony has been given or a statement has been submitted.';

                trigger OnAction()
                begin
                    if not Confirm('Close expert witness case %1? This will set the case to closed and record today as the closed date.', false, Rec.CaseNo) then
                        exit;
                    Rec.CloseCase();
                    CurrPage.Update(false);
                end;
            }
            action(InvoiceFee)
            {
                ApplicationArea = All;
                Caption = 'Mark as Invoiced';
                Enabled = CanInvoiceExpr;
                Image = Invoice;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Records that the agreed expert witness fee has been invoiced to the requesting party.';

                trigger OnAction()
                begin
                    if not Confirm('Mark the agreed fee of %1 as invoiced for case %2?', false, Rec.AgreedFee, Rec.CaseNo) then
                        exit;
                    Rec.MarkInvoiced();
                    CurrPage.Update(false);
                end;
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
        CanInPreparationExpr := Rec.TestimonyStatus = Rec.TestimonyStatus::Engaged;
        CanSubmitStatementExpr := Rec.TestimonyStatus = Rec.TestimonyStatus::InPreparation;
        CanGiveTestimonyExpr := Rec.TestimonyStatus in [Rec.TestimonyStatus::InPreparation, Rec.TestimonyStatus::StatementSubmitted];
        CanCloseCaseExpr := Rec.TestimonyStatus in [Rec.TestimonyStatus::TestimonyGiven, Rec.TestimonyStatus::StatementSubmitted];
        CanInvoiceExpr := not Rec.Invoiced and (Rec.AgreedFee > 0);

        case Rec.TestimonyStatus of
            Rec.TestimonyStatus::CaseClosed:
                StatusStyleExpr := 'Favorable';
            Rec.TestimonyStatus::TestimonyGiven,
            Rec.TestimonyStatus::StatementSubmitted:
                StatusStyleExpr := 'Attention';
            else
                StatusStyleExpr := 'Standard';
        end;
    end;
}
