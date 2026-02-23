namespace Nubimancy.MysticalRoute.Rush;

/// <summary>
/// Configuration list page for managing rush pricing tiers.
/// </summary>
page 50035 RushPricingTierList
{
    ApplicationArea = 'Nubimancy-Logistics';
    Caption = 'Rush Pricing Tiers';
    PageType = List;
    AboutTitle = 'About Rush Pricing Tiers';
    AboutText = 'Configure the surcharge percentages, maximum delivery windows, and portal priority for each rush delivery tier. ExpediteShipment reads these settings when marking a shipment for expedited handling.';
    SourceTable = RushPricingTier;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(TierCode; Rec.TierCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the rush tier code.';
                }
                field(TierName; Rec.TierName)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the display name for this tier.';
                }
                field(SurchargePercent; Rec.SurchargePercent)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the surcharge percentage applied to the base shipment cost.';
                }
                field(MaxDeliveryHours; Rec.MaxDeliveryHours)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the maximum permitted transit time in hours for this tier.';
                }
                field(PortalPriority; Rec.PortalPriority)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies whether shipments at this tier receive priority portal slot allocation.';
                }
                field(SkipOptionalSafetyChecks; Rec.SkipOptionalSafetyChecks)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies whether optional safety verification steps may be bypassed for this tier.';
                }
            }
        }
    }
}
