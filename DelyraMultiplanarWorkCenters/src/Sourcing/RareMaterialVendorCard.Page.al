namespace Nubimancy.MultiPlanar.Sourcing;

page 59012 RareMaterialVendorCard
{
    Caption = 'Rare Material Vendor Card';
    PageType = Card;
    SourceTable = RareMaterialVendor;
    ApplicationArea = 'Nubimancy-Workshop';
    AboutTitle = 'Exotic material supplier profile';
    AboutText = 'Manage a single exotic material vendor. Record realm location, material specialisation, ethical sourcing credentials, and reliability rating. Use the workflow actions to advance the vendor through the onboarding lifecycle from Prospect to Approved supplier.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(VendorNo; Rec.VendorNo)
                {
                    Caption = 'Vendor No.';
                    ToolTip = 'Specifies the unique code for this vendor.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(VendorName; Rec.VendorName)
                {
                    Caption = 'Vendor Name';
                    ToolTip = 'Specifies the name of the vendor.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(Status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the current onboarding status.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    StyleExpr = StatusStyle;
                }
                field(BCVendorNo; Rec.BCVendorNo)
                {
                    Caption = 'BC Vendor No.';
                    ToolTip = 'Specifies the linked BC Vendor record for purchasing integration.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
            }
            group(Location)
            {
                Caption = 'Realm & Specialisation';

                field(Realm; Rec.Realm)
                {
                    Caption = 'Realm';
                    ToolTip = 'Specifies the realm where this vendor operates.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(RealmCode; Rec.RealmCode)
                {
                    Caption = 'Realm Code';
                    ToolTip = 'Specifies the BC Country/Region code for the vendor''s realm.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(Specialisation; Rec.Specialisation)
                {
                    Caption = 'Specialisation';
                    ToolTip = 'Specifies the vendor''s material specialisation.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    MultiLine = true;
                }
            }
            group(EthicsAndQuality)
            {
                Caption = 'Ethics & Reliability';

                field(EthicalSourcingCertified; Rec.EthicalSourcingCertified)
                {
                    Caption = 'Ethical Sourcing Certified';
                    ToolTip = 'Specifies whether this vendor holds an ethical sourcing certification.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(EthicalCertificationRef; Rec.EthicalCertificationRef)
                {
                    Caption = 'Ethical Certification Ref.';
                    ToolTip = 'Specifies the certification reference or issuing authority.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(ReliabilityRating; Rec.ReliabilityRating)
                {
                    Caption = 'Reliability Rating';
                    ToolTip = 'Specifies the vendor reliability rating (0.0-10.0).';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
            }
            group(Contact)
            {
                Caption = 'Contact';

                field(ContactName; Rec.ContactName)
                {
                    Caption = 'Contact Name';
                    ToolTip = 'Specifies the primary contact name.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(ContactEmail; Rec.ContactEmail)
                {
                    Caption = 'Contact Email';
                    ToolTip = 'Specifies the contact email or magical communication address.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
            }
            group(Dates)
            {
                Caption = 'Dates';

                field(OnboardingDate; Rec.OnboardingDate)
                {
                    Caption = 'Onboarding Date';
                    ToolTip = 'Specifies the date this vendor was approved.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    Editable = false;
                }
                field(LastReviewDate; Rec.LastReviewDate)
                {
                    Caption = 'Last Review Date';
                    ToolTip = 'Specifies the date this vendor record was last reviewed.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
            }
            group(AdditionalInfo)
            {
                Caption = 'Notes';

                field(Notes; Rec.Notes)
                {
                    Caption = 'Notes';
                    ToolTip = 'Specifies additional notes about this vendor.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(BeginEvaluation)
            {
                Caption = 'Begin Evaluation';
                ToolTip = 'Advance this vendor from Prospect to Under Evaluation status.';
                ApplicationArea = 'Nubimancy-Workshop';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status = Rec.Status::Prospect;

                trigger OnAction()
                var
                    Workflow: Codeunit VendorOnboardingWorkflow;
                begin
                    Workflow.BeginEvaluation(Rec.VendorNo);
                    CurrPage.Update(false);
                end;
            }
            action(ApproveVendor)
            {
                Caption = 'Approve Vendor';
                ToolTip = 'Approve this vendor as an authorised exotic material supplier.';
                ApplicationArea = 'Nubimancy-Workshop';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status = Rec.Status::UnderEvaluation;

                trigger OnAction()
                var
                    Workflow: Codeunit VendorOnboardingWorkflow;
                begin
                    Workflow.ApproveVendor(Rec.VendorNo, Rec.BCVendorNo);
                    CurrPage.Update(false);
                end;
            }
            action(RejectVendor)
            {
                Caption = 'Reject Vendor';
                ToolTip = 'Reject this vendor after evaluation.';
                ApplicationArea = 'Nubimancy-Workshop';
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status in [Rec.Status::Prospect, Rec.Status::UnderEvaluation];

                trigger OnAction()
                var
                    Workflow: Codeunit VendorOnboardingWorkflow;
                begin
                    Workflow.RejectVendor(Rec.VendorNo);
                    CurrPage.Update(false);
                end;
            }
            action(SuspendVendor)
            {
                Caption = 'Suspend';
                ToolTip = 'Suspend this approved vendor (e.g., ethical sourcing violation or quality failure).';
                ApplicationArea = 'Nubimancy-Workshop';
                Image = Pause;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status = Rec.Status::Approved;

                trigger OnAction()
                var
                    Workflow: Codeunit VendorOnboardingWorkflow;
                begin
                    Workflow.SuspendVendor(Rec.VendorNo);
                    CurrPage.Update(false);
                end;
            }
            action(ReinstateVendor)
            {
                Caption = 'Reinstate';
                ToolTip = 'Reinstate a suspended vendor back to Approved status after remediation review.';
                ApplicationArea = 'Nubimancy-Workshop';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status = Rec.Status::Suspended;

                trigger OnAction()
                var
                    Workflow: Codeunit VendorOnboardingWorkflow;
                begin
                    Workflow.ReinstateVendor(Rec.VendorNo);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStatusStyle();
    end;

    local procedure SetStatusStyle()
    begin
        case Rec.Status of
            Rec.Status::Approved:
                StatusStyle := 'Favorable';
            Rec.Status::UnderEvaluation:
                StatusStyle := 'Attention';
            Rec.Status::Prospect:
                StatusStyle := 'Standard';
            Rec.Status::Suspended:
                StatusStyle := 'Unfavorable';
            Rec.Status::Rejected:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;
    end;

    var
        StatusStyle: Text;
}
