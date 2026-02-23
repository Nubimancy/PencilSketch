namespace Nubimancy.CaravanFestival.Insurance;

page 52051 CargoInsurancePolicyList
{
    ApplicationArea = All;
    Caption = 'Cargo Insurance Policies';
    PageType = List;
    SourceTable = "Cargo Insurance Policy";
    CardPageId = "Cargo Insurance Policy Card";
    AboutTitle = 'About Cargo Insurance Policies';
    AboutText = 'Browse and manage all cargo insurance policies. Policies are associated with shipments and track coverage, premiums, and policy periods.';

    layout
    {
        area(Content)
        {
            repeater(PolicyLines)
            {
                field(PolicyNo; Rec.PolicyNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the policy number.';
                }
                field(ShipmentNo; Rec.ShipmentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the covered shipment.';
                }
                field(CustomerNo; Rec.CustomerNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the policy holder.';
                }
                field(CoverageAmount; Rec.CoverageAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the coverage amount.';
                }
                field(Premium; Rec.Premium)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the premium amount.';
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
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the policy status.';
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
            action(NewPolicy)
            {
                ApplicationArea = All;
                Caption = 'New Policy';
                ToolTip = 'Create a new cargo insurance policy.';
                Image = New;
                RunObject = Page "Cargo Insurance Policy Card";
                RunPageMode = Create;
            }
        }
        area(Promoted)
        {
            actionref(NewPolicy_Promoted; NewPolicy)
            {
            }
        }
    }
}
