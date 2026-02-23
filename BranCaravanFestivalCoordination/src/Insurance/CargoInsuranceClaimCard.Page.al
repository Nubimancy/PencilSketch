namespace Nubimancy.CaravanFestival.Insurance;

page 52052 CargoInsuranceClaimCard
{
    ApplicationArea = All;
    Caption = 'Cargo Insurance Claim Card';
    PageType = Card;
    SourceTable = "Cargo Insurance Claim";
    AboutTitle = 'About Cargo Insurance Claims';
    AboutText = 'Manage insurance claims against cargo policies. Track incident details, claimed and settled amounts, assessors, and claim status through the review lifecycle.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(ClaimNo; Rec.ClaimNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique claim number.';
                }
                field(PolicyNo; Rec.PolicyNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the policy this claim is filed against.';
                }
                field(ClaimStatus; Rec.ClaimStatus)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current claim status.';
                }
                field(Assessor; Rec.Assessor)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assessor handling this claim.';
                }
            }
            group(Incident)
            {
                Caption = 'Incident';

                field(IncidentDate; Rec.IncidentDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the incident occurred.';
                }
                field(IncidentDescription; Rec.IncidentDescription)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the incident description.';
                    MultiLine = true;
                }
            }
            group(Financials)
            {
                Caption = 'Financial Details';

                field(ClaimedAmount; Rec.ClaimedAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount claimed.';
                }
                field(SettledAmount; Rec.SettledAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the settled payout amount.';
                }
            }
            group(Timeline)
            {
                Caption = 'Timeline';

                field(FiledDate; Rec.FiledDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the claim was filed.';
                }
                field(SettledDate; Rec.SettledDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the claim was settled.';
                }
            }
            group(Resolution)
            {
                Caption = 'Resolution';

                field(RejectionReason; Rec.RejectionReason)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reason for rejection if applicable.';
                    MultiLine = true;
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
            action(Approve)
            {
                ApplicationArea = All;
                Caption = 'Approve';
                ToolTip = 'Approve this insurance claim and move it to settled status.';
                Image = Approve;
                Enabled = Rec.ClaimStatus = Rec.ClaimStatus::UnderReview;

                trigger OnAction()
                begin
                    Rec.ClaimStatus := Rec.ClaimStatus::Approved;
                    Rec.Modify(true);
                end;
            }
            action(Reject)
            {
                ApplicationArea = All;
                Caption = 'Reject';
                ToolTip = 'Reject this insurance claim.';
                Image = Reject;
                Enabled = Rec.ClaimStatus = Rec.ClaimStatus::UnderReview;

                trigger OnAction()
                begin
                    Rec.ClaimStatus := Rec.ClaimStatus::Rejected;
                    Rec.SettledDate := Today();
                    Rec.Modify(true);
                end;
            }
            action(Settle)
            {
                ApplicationArea = All;
                Caption = 'Settle';
                ToolTip = 'Mark this claim as settled and record the settlement date.';
                Image = Post;
                Enabled = Rec.ClaimStatus = Rec.ClaimStatus::Approved;

                trigger OnAction()
                begin
                    Rec.ClaimStatus := Rec.ClaimStatus::Settled;
                    Rec.SettledDate := Today();
                    Rec.Modify(true);
                end;
            }
        }
        area(Promoted)
        {
            actionref(Approve_Promoted; Approve)
            {
            }
            actionref(Reject_Promoted; Reject)
            {
            }
            actionref(Settle_Promoted; Settle)
            {
            }
        }
    }
}
