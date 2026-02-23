namespace Nubimancy.AleQuality.Brewery;

page 62051 BrewerySourcingContractCard
{
    ApplicationArea = All;
    Caption = 'Brewery Sourcing Contract';
    PageType = Card;
    SourceTable = BrewerySourcingContract;
    AboutTitle = 'About Brewery Sourcing Contracts';
    AboutText = 'Manage brewery sourcing agreements for the Port & Pour distribution network. Track contract type, quality standards, volume commitments, exclusivity arrangements, and schedule consultation visits to monitor brewery performance.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(ContractNo; Rec.ContractNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract number.';
                }
                field(BreweryVendorNo; Rec.BreweryVendorNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the brewery vendor.';
                }
                field(BreweryVendorName; Rec.BreweryVendorName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the brewery vendor name.';
                }
                field(ContractType; Rec.ContractType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract type.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current contract status.';
                }
            }
            group(Terms)
            {
                Caption = 'Contract Terms';

                field(QualityStandardCode; Rec.QualityStandardCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality standard checkpoint applied to this contract.';
                }
                field(MinVolumeCommitment; Rec.MinVolumeCommitment)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum volume commitment in barrels per period.';
                }
                field(ExclusivityFlag; Rec.ExclusivityFlag)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is an exclusivity arrangement.';
                }
                field(ContractStart; Rec.ContractStart)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract start date.';
                }
                field(ContractEnd; Rec.ContractEnd)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract end date.';
                }
            }
            group(AdditionalInfo)
            {
                Caption = 'Additional Information';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies additional notes or contract terms.';
                }
            }
        }
        area(FactBoxes)
        {
            part(ConsultationRecords; BreweryConsultationFactBox)
            {
                ApplicationArea = All;
                SubPageLink = ContractNo = field(ContractNo);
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
            action(Activate)
            {
                ApplicationArea = All;
                Caption = 'Activate';
                Image = Approve;
                ToolTip = 'Activate this sourcing contract.';

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Active;
                    Rec.Modify(true);
                end;
            }
            action(Suspend)
            {
                ApplicationArea = All;
                Caption = 'Suspend';
                Image = Reject;
                ToolTip = 'Suspend this sourcing contract pending review.';

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Suspended;
                    Rec.Modify(true);
                end;
            }
            action(NewConsultation)
            {
                ApplicationArea = All;
                Caption = 'New Consultation';
                Image = NewDocument;
                ToolTip = 'Create a new consultation record for this brewery contract.';
                RunObject = page BreweryConsultationCard;
                RunPageLink = ContractNo = field(ContractNo), BreweryVendorNo = field(BreweryVendorNo);
                RunPageMode = Create;
            }
        }
        area(Navigation)
        {
            action(Consultations)
            {
                ApplicationArea = All;
                Caption = 'Consultations';
                Image = History;
                ToolTip = 'View all consultation records for this sourcing contract.';
                RunObject = page BreweryConsultationList;
                RunPageLink = ContractNo = field(ContractNo);
            }
        }
    }
}
