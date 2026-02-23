namespace Nubimancy.AleQuality.Brewery;

page 62052 BrewerySourcingContractList
{
    ApplicationArea = All;
    Caption = 'Brewery Sourcing Contracts';
    PageType = List;
    CardPageId = BrewerySourcingContractCard;
    SourceTable = BrewerySourcingContract;
    UsageCategory = Lists;
    AboutTitle = 'About Brewery Sourcing Contracts';
    AboutText = 'Browse all brewery sourcing contracts in the Port & Pour network. Filter by status, contract type, or brewery vendor to manage your supplier agreements.';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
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
                    ToolTip = 'Specifies the type of sourcing contract.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract status.';
                }
                field(QualityStandardCode; Rec.QualityStandardCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality standard applied.';
                }
                field(MinVolumeCommitment; Rec.MinVolumeCommitment)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum volume commitment in barrels.';
                }
                field(ExclusivityFlag; Rec.ExclusivityFlag)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether exclusivity is in effect.';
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
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewContract)
            {
                ApplicationArea = All;
                Caption = 'New';
                Image = New;
                ToolTip = 'Create a new brewery sourcing contract.';
                RunObject = page BrewerySourcingContractCard;
                RunPageMode = Create;
            }
        }
    }
}
