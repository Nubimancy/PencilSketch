namespace Nubimancy.MysticalRoute.Rush;

/// <summary>
/// Defines surcharge percentages and delivery constraints for each rush delivery tier.
/// ExpediteShipment reads this table to apply the correct surcharge and enforce the
/// maximum delivery window when skipping optional safety-check steps.
/// </summary>
table 50022 RushPricingTier
{
    Caption = 'Rush Pricing Tier';
    DataClassification = CustomerContent;
    LookupPageId = RushPricingTierList;
    DrillDownPageId = RushPricingTierList;

    fields
    {
        field(1; TierCode; Enum RushPricingTierEnum)
        {
            Caption = 'Tier Code';
            ToolTip = 'Specifies the rush delivery tier.';
            DataClassification = CustomerContent;
        }
        field(2; TierName; Text[50])
        {
            Caption = 'Tier Name';
            ToolTip = 'Specifies the display name for this rush tier.';
            DataClassification = CustomerContent;
        }
        field(10; SurchargePercent; Decimal)
        {
            Caption = 'Surcharge %';
            ToolTip = 'Specifies the surcharge percentage added to the base shipment cost for this rush tier.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            MaxValue = 1000;
        }
        field(20; MaxDeliveryHours; Decimal)
        {
            Caption = 'Max Delivery Hours';
            ToolTip = 'Specifies the maximum permitted transit time in hours for this rush tier.';
            DataClassification = CustomerContent;
            DecimalPlaces = 1 : 1;
            MinValue = 0;
        }
        field(30; PortalPriority; Boolean)
        {
            Caption = 'Portal Priority';
            ToolTip = 'Specifies whether this tier entitles the shipment to priority portal slot allocation over standard bookings.';
            DataClassification = CustomerContent;
        }
        field(40; SkipOptionalSafetyChecks; Boolean)
        {
            Caption = 'Skip Optional Safety Checks';
            ToolTip = 'Specifies whether ExpediteShipment is permitted to bypass non-mandatory safety verification steps for this tier. Skipped steps are audited on the shipment.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; TierCode)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; TierCode, TierName, SurchargePercent, MaxDeliveryHours)
        {
        }
    }
}
