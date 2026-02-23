namespace Nubimancy.EnchantRefresh.BulkInstitutional;

page 60056 VolumePricingTierList
{
    ApplicationArea = All;
    Caption = 'Volume Pricing Tiers';
    PageType = List;
    AboutTitle = 'Configure volume pricing tiers';
    AboutText = 'Define the discount bands applied to bulk institutional orders. Each tier specifies a quantity range and discount percentage. Assign tiers to institutional accounts to automatically apply discounts on bulk orders.';
    SourceTable = VolumePricingTier;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Tier Code"; Rec.TierCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique tier code.';
                }
                field("Tier Name"; Rec.TierName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the tier name.';
                }
                field("Min. Quantity"; Rec.MinQuantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum quantity for this tier.';
                }
                field("Max. Quantity"; Rec.MaxQuantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum quantity for this tier (0 = unlimited).';
                }
                field("Discount %"; Rec.DiscountPercent)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the discount percentage for orders in this quantity band.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional information about this tier.';
                }
            }
        }
    }
}
