namespace Nubimancy.MysticalRoute.Rush;

/// <summary>
/// Classifies the rush delivery tier applied to a shipment.
/// Each tier maps to a surcharge percentage and a maximum delivery window in hours.
/// See RushPricingTier table for the full configuration per tier.
/// </summary>
enum 50016 RushPricingTierEnum
{
    Extensible = true;

    value(0; Standard)
    {
        Caption = 'Standard';
    }
    value(1; Express)
    {
        Caption = 'Express';
    }
    value(2; Priority)
    {
        Caption = 'Priority';
    }
    value(3; Emergency)
    {
        Caption = 'Emergency';
    }
}
