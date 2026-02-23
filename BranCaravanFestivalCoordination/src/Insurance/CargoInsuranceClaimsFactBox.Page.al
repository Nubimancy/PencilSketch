namespace Nubimancy.CaravanFestival.Insurance;

page 52054 CargoInsuranceClaimsFactBox
{
    ApplicationArea = All;
    Caption = 'Claims';
    PageType = ListPart;
    SourceTable = "Cargo Insurance Claim";
    AboutTitle = 'About Claims FactBox';
    AboutText = 'Shows all claims filed against the selected insurance policy.';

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
                field(ClaimStatus; Rec.ClaimStatus)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the claim status.';
                }
            }
        }
    }
}
