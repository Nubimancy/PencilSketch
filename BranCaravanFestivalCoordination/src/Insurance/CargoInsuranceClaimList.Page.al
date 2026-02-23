namespace Nubimancy.CaravanFestival.Insurance;

page 52053 CargoInsuranceClaimList
{
    ApplicationArea = All;
    Caption = 'Cargo Insurance Claims';
    PageType = List;
    SourceTable = "Cargo Insurance Claim";
    CardPageId = "Cargo Insurance Claim Card";
    AboutTitle = 'About Cargo Insurance Claims';
    AboutText = 'Browse all insurance claims filed against cargo policies. Filter by status to manage open reviews, approvals, and settlements.';

    layout
    {
        area(Content)
        {
            repeater(ClaimLines)
            {
                field(ClaimNo; Rec.ClaimNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the claim number.';
                }
                field(PolicyNo; Rec.PolicyNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the associated policy.';
                }
                field(IncidentDate; Rec.IncidentDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the incident date.';
                }
                field(ClaimedAmount; Rec.ClaimedAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the claimed amount.';
                }
                field(SettledAmount; Rec.SettledAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the settled amount.';
                }
                field(Assessor; Rec.Assessor)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assessor.';
                }
                field(ClaimStatus; Rec.ClaimStatus)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the claim status.';
                }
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
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewClaim)
            {
                ApplicationArea = All;
                Caption = 'New Claim';
                ToolTip = 'File a new insurance claim.';
                Image = New;
                RunObject = Page "Cargo Insurance Claim Card";
                RunPageMode = Create;
            }
        }
        area(Promoted)
        {
            actionref(NewClaim_Promoted; NewClaim)
            {
            }
        }
    }
}
