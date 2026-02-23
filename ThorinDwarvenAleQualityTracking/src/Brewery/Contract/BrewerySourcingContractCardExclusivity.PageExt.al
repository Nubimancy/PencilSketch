namespace Nubimancy.AleQuality.Brewery;

/// Extends the Brewery Sourcing Contract Card with an Exclusivity Arrangements subpage
/// and a conflict-check action so users can review and enforce exclusivity terms directly
/// from the contract record.
pageextension 62057 BrewerySourcingContractCardExclusivity extends BrewerySourcingContractCard
{
    layout
    {
        addafter(AdditionalInfo)
        {
            part(ExclusivityArrangements; ExclusivityArrangementSubpage)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Exclusivity Arrangements';
                SubPageLink = ContractNo = field(ContractNo);
                ToolTip = 'Shows the exclusivity arrangements defined for this sourcing contract. Each line specifies the type, ale category, territory, and effective dates of an exclusivity restriction.';
            }
        }
    }

    actions
    {
        addafter(NewConsultation)
        {
            action(CheckExclusivityConflicts)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Check Exclusivity Conflicts';
                Image = Warning;
                ToolTip = 'Validate that this sourcing contract does not violate any active exclusivity arrangements for the same territory and ale category.';

                trigger OnAction()
                var
                    ExclusivityConflictChecker: Codeunit ExclusivityConflictChecker;
                begin
                    ExclusivityConflictChecker.CheckContract(Rec);
                end;
            }
        }
    }
}
