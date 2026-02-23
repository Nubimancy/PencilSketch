namespace Nubimancy.TavernNetwork.LimitedEdition;

using Nubimancy.TavernNetwork.TavernProfile;

/// <summary>
/// Card page for managing a Premium Customer Profile. Displays tier and priority
/// score alongside allocation history. Provides actions to process this customer's
/// priority allocations across open limited edition runs.
/// </summary>
page 63059 PremiumCustomerProfileCard
{
    ApplicationArea = 'Nubimancy-Distribution';
    Caption = 'Premium Customer Profile';
    PageType = Card;
    SourceTable = PremiumCustomerProfile;
    AboutTitle = 'About Premium Customer Profile';
    AboutText = 'Premium customers (Collector and Exclusive tiers) receive priority access to limited edition ale allocations. Exclusive tier is always processed first, then Collector. Within each tier, the Allocation Priority Score determines order. Use the ''Process Priority Allocations'' action to fulfil this customer''s open waitlist entries ahead of standard queue processing.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(ProfileNo.; Rec.ProfileNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the unique profile identifier.';
                }
                field(CustomerNo.; Rec.CustomerNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the customer linked to this premium profile.';
                }
                field(CustomerName; Rec.CustomerName)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the customer name.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies whether this premium profile is active for allocation priority processing.';
                }
            }
            group(PrioritySettings)
            {
                Caption = 'Priority Settings';

                field(Tier; Rec.Tier)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the premium tier: Collector or Exclusive. Exclusive is processed first.';
                    StyleExpr = TierStyle;
                }
                field(AllocationPriorityScore; Rec.AllocationPriorityScore)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the priority score within this tier (0-100). Higher scores are served first.';
                }
                field(MemberSince; Rec.MemberSince)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the date this customer joined the premium programme.';
                }
            }
            group(Preferences)
            {
                Caption = 'Preferences';

                field(PreferredAleTypes; Rec.PreferredAleTypes)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    MultiLine = true;
                    ToolTip = 'Specifies preferred ale types or categories (comma-separated item codes) for targeted allocation matching.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    MultiLine = true;
                    ToolTip = 'Specifies any special handling notes for this premium customer.';
                }
            }
            group(AllocationStats)
            {
                Caption = 'Allocation History';

                field(TotalAllocationsReceived; Rec.TotalAllocationsReceived)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the total number of limited edition units fulfilled for this customer over all time.';
                }
                field(LastAllocationDate; Rec.LastAllocationDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the date of the most recent limited edition fulfilment.';
                }
            }
        }
        area(FactBoxes)
        {
            part(AllocationHistory; PremiumCustomerAllocationHistoryFactBox)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Fulfilled Allocations';
                SubPageLink = CustomerNo. = field(CustomerNo.), Fulfilled = const(true);
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = 'Nubimancy-Distribution';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ProcessPriorityAllocations)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Process Priority Allocations';
                Image = Allocate;
                ToolTip = 'Process all open waitlist entries for this premium customer ahead of the standard queue, respecting their tier and priority score.';
                Enabled = Rec.Active;

                trigger OnAction()
                var
                    PriorityAllocator: Codeunit PremiumAllocationProcessor;
                begin
                    PriorityAllocator.ProcessCustomerPriorityAllocations(Rec.CustomerNo.);
                    CurrPage.Update(false);
                end;
            }
            action(ActivateProfile)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Activate Profile';
                Image = Approve;
                ToolTip = 'Activate this premium customer profile so it is included in priority allocation processing.';
                Enabled = not Rec.Active;

                trigger OnAction()
                begin
                    Rec.Active := true;
                    Rec.Modify(true);
                end;
            }
            action(DeactivateProfile)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Deactivate Profile';
                Image = Stop;
                ToolTip = 'Deactivate this premium customer profile to exclude them from priority allocation processing.';
                Enabled = Rec.Active;

                trigger OnAction()
                begin
                    Rec.Active := false;
                    Rec.Modify(true);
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
