namespace Nubimancy.TavernNetwork.LimitedEdition;

using Nubimancy.TavernNetwork.TavernProfile;

/// <summary>
/// FactBox showing all fulfilled waitlist entries for a given premium customer,
/// providing a quick view of their limited edition allocation history.
/// </summary>
page 63058 PremiumCustomerAllocationHistoryFactBox
{
    ApplicationArea = 'Nubimancy-Distribution';
    Caption = 'Allocation History';
    PageType = ListPart;
    SourceTable = AllocationWaitlist;
    Editable = false;
    AboutTitle = 'About Allocation History';
    AboutText = 'Shows all limited edition allocations fulfilled for this premium customer. Use this to review their history and adjust their priority score or preferred ale types.';

    layout
    {
        area(Content)
        {
            repeater(Entries)
            {
                field(AllocationNo.; Rec.AllocationNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the limited edition allocation number.';
                }
                field(FulfilledQuantity; Rec.FulfilledQuantity)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the number of units fulfilled for this entry.';
                }
                field(FulfilledDate; Rec.FulfilledDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the date this allocation was fulfilled.';
                }
                field(Position; Rec.Position)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the waitlist position this customer held when fulfilled.';
                }
            }
        }
    }
}
