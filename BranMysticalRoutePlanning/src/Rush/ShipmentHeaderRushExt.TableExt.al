namespace Nubimancy.MysticalRoute.Rush;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Extends NimbusSupply ShipmentHeader with rush delivery flag and pricing tier.
/// ExpediteShipment writes these fields; the surcharge is applied to shipment cost.
/// </summary>
tableextension 50029 ShipmentHeaderRushExt extends "Shipment Header"
{
    fields
    {
        field(50030; PTERushDelivery; Boolean)
        {
            Caption = 'Rush Delivery';
            ToolTip = 'Specifies whether this shipment has been expedited as a rush delivery. When true, optional safety checks may be skipped and a surcharge applies.';
            DataClassification = CustomerContent;
        }
        field(50031; PTERushPricingTierCode; Enum RushPricingTierEnum)
        {
            Caption = 'Rush Pricing Tier';
            ToolTip = 'Specifies the rush pricing tier applied to this shipment, which determines the surcharge percentage and maximum delivery window.';
            DataClassification = CustomerContent;
        }
        field(50032; PTERushSurchargeAmount; Decimal)
        {
            Caption = 'Rush Surcharge Amount';
            ToolTip = 'Specifies the surcharge amount calculated from the rush pricing tier and applied to the total shipment cost.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            Editable = false;
        }
        field(50033; PTEOptionalSafetyChecksSkipped; Boolean)
        {
            Caption = 'Optional Safety Checks Skipped';
            ToolTip = 'Specifies whether optional safety verification steps were bypassed during expedition. Auditable record for compliance review.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50034; PTEExpeditedDateTime; DateTime)
        {
            Caption = 'Expedited DateTime';
            ToolTip = 'Specifies the date and time when ExpediteShipment was invoked for this shipment.';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}
