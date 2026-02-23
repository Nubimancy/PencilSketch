namespace Nubimancy.CaravanFestival.Insurance;

page 52050 CargoInsurancePolicyCard
{
    ApplicationArea = All;
    Caption = 'Cargo Insurance Policy Card';
    PageType = Card;
    SourceTable = "Cargo Insurance Policy";
    AboutTitle = 'About Cargo Insurance Policies';
    AboutText = 'Manage insurance policies covering cargo shipments. Track coverage amounts, premiums, policy periods, and related claims.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(PolicyNo; Rec.PolicyNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique policy number.';
                }
                field(ShipmentNo; Rec.ShipmentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the shipment covered by this policy.';
                }
                field(CustomerNo; Rec.CustomerNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the policy holder (customer).';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the policy.';
                }
            }
            group(Coverage)
            {
                Caption = 'Coverage';

                field(CoverageAmount; Rec.CoverageAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum coverage amount.';
                }
                field(Premium; Rec.Premium)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the insurance premium.';
                }
                field(PolicyStart; Rec.PolicyStart)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the policy start date.';
                }
                field(PolicyEnd; Rec.PolicyEnd)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the policy end date.';
                }
            }
            group(AdditionalInfo)
            {
                Caption = 'Additional Information';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any additional notes about this policy.';
                    MultiLine = true;
                }
            }
        }
        area(FactBoxes)
        {
            part(Claims; CargoInsuranceClaimsFactBox)
            {
                ApplicationArea = All;
                SubPageLink = PolicyNo = field(PolicyNo);
                Caption = 'Claims';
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
            action(FileClaim)
            {
                ApplicationArea = All;
                Caption = 'File Claim';
                ToolTip = 'Open a new claim against this insurance policy.';
                Image = NewDocument;

                trigger OnAction()
                var
                    Claim: Record "Cargo Insurance Claim";
                    ClaimCard: Page "Cargo Insurance Claim Card";
                begin
                    Claim.Init();
                    Claim.PolicyNo := Rec.PolicyNo;
                    Claim.FiledDate := Today();
                    Claim."Claim Status" := "Claim Status"::Open;
                    ClaimCard.SetRecord(Claim);
                    ClaimCard.RunModal();
                end;
            }
        }
        area(Navigation)
        {
            action(ViewClaims)
            {
                ApplicationArea = All;
                Caption = 'Claims';
                ToolTip = 'View all claims filed against this policy.';
                Image = List;
                RunObject = Page "Cargo Insurance Claim List";
                RunPageLink = PolicyNo = field(PolicyNo);
            }
        }
        area(Promoted)
        {
            actionref(FileClaim_Promoted; FileClaim)
            {
            }
            actionref(ViewClaims_Promoted; ViewClaims)
            {
            }
        }
    }
}
