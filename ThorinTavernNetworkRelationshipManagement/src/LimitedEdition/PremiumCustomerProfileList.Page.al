namespace Nubimancy.TavernNetwork.LimitedEdition;

/// <summary>
/// List page for browsing and managing all premium customer profiles.
/// Supports filtering by tier and active status. Used to review the full
/// premium membership and their priority scores.
/// </summary>
page 63060 PremiumCustomerProfileList
{
    ApplicationArea = 'Nubimancy-Distribution';
    Caption = 'Premium Customer Profiles';
    CardPageId = PremiumCustomerProfileCard;
    PageType = List;
    SourceTable = PremiumCustomerProfile;
    AboutTitle = 'About Premium Customer Profiles';
    AboutText = 'Premium customers (Collector and Exclusive tier) receive priority access to limited edition ale allocations. Exclusive tier members are always processed first, then Collector, with Allocation Priority Score determining order within each tier.';

    layout
    {
        area(Content)
        {
            repeater(Profiles)
            {
                field(ProfileNo.; Rec.ProfileNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the profile identifier.';
                }
                field(CustomerNo.; Rec.CustomerNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the customer linked to this profile.';
                }
                field(CustomerName; Rec.CustomerName)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the customer name.';
                }
                field(Tier; Rec.Tier)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the premium tier: Collector or Exclusive.';
                    StyleExpr = TierStyle;
                }
                field(AllocationPriorityScore; Rec.AllocationPriorityScore)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the priority score within the tier (0-100, higher = served first).';
                }
                field(MemberSince; Rec.MemberSince)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies when this customer joined the premium programme.';
                }
                field(TotalAllocationsReceived; Rec.TotalAllocationsReceived)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the total units fulfilled for this customer over all time.';
                }
                field(LastAllocationDate; Rec.LastAllocationDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the date of the most recent fulfilment.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies whether this profile is active for priority processing.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RunPriorityPass)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Run Priority Allocation Pass';
                Image = Allocate;
                ToolTip = 'Opens the Limited Edition Allocation list to select an allocation and run the full premium priority pass (Exclusive then Collector before standard queue).';

                trigger OnAction()
                var
                    AllocList: Page LimitedEditionAllocationCard;
                    Allocation: Record LimitedEditionAllocation;
                    PriorityProcessor: Codeunit PremiumAllocationProcessor;
                begin
                    Allocation.SetRange(Status, Allocation.Status::Open);
                    if Page.RunModal(0, Allocation) = Action::LookupOK then
                        PriorityProcessor.RunPriorityAllocationRun(Allocation.AllocationNo.);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStyles();
    end;

    local procedure SetStyles()
    begin
        case Rec.Tier of
            Rec.Tier::Exclusive:
                TierStyle := 'Strong';
            Rec.Tier::Collector:
                TierStyle := 'Favorable';
            else
                TierStyle := 'Standard';
        end;
    end;

    var
        TierStyle: Text;
}
