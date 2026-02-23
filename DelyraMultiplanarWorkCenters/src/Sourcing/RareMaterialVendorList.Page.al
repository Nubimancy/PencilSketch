namespace Nubimancy.MultiPlanar.Sourcing;

page 59011 RareMaterialVendorList
{
    Caption = 'Rare Material Vendors';
    PageType = List;
    SourceTable = RareMaterialVendor;
    CardPageId = RareMaterialVendorCard;
    ApplicationArea = 'Nubimancy-Workshop';
    UsageCategory = Lists;
    AboutTitle = 'Exotic material vendor catalog';
    AboutText = 'Browse and manage the catalog of exotic material suppliers from across the realms. Track ethical sourcing certification, reliability ratings, and vendor onboarding status for Delyra''s enchanting supply chain.';

    layout
    {
        area(Content)
        {
            repeater(Vendors)
            {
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
                field(Realm; Rec.Realm)
                {
                    Caption = 'Realm';
                    ToolTip = 'Specifies the realm where this vendor operates.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(Specialisation; Rec.Specialisation)
                {
                    Caption = 'Specialisation';
                    ToolTip = 'Specifies the vendor''s material specialisation.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(EthicalSourcingCertified; Rec.EthicalSourcingCertified)
                {
                    Caption = 'Ethical Cert.';
                    ToolTip = 'Specifies whether this vendor holds an ethical sourcing certification.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(ReliabilityRating; Rec.ReliabilityRating)
                {
                    Caption = 'Reliability';
                    ToolTip = 'Specifies the vendor reliability rating (0.0-10.0).';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(Status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the current onboarding status.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    StyleExpr = StatusStyle;
                }
                field(OnboardingDate; Rec.OnboardingDate)
                {
                    Caption = 'Onboarding Date';
                    ToolTip = 'Specifies the date this vendor was approved.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = 'Nubimancy-Workshop';
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = 'Nubimancy-Workshop';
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
