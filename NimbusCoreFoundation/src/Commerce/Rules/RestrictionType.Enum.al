namespace Nimbus.CoreFoundation.Commerce.Rules;

/// <summary>
/// Trade restriction type classifications
/// </summary>
enum 80005 RestrictionType
{
    Extensible = true;

    value(0; None)
    {
        Caption = 'None';
    }
    value(1; ItemCategory)
    {
        Caption = 'Item Category';
    }
    value(2; MagicalIntensity)
    {
        Caption = 'Magical Intensity';
    }
    value(3; CulturalSensitivity)
    {
        Caption = 'Cultural Sensitivity';
    }
    value(4; SeasonalRestriction)
    {
        Caption = 'Seasonal Restriction';
    }
    value(5; QuantityLimit)
    {
        Caption = 'Quantity Limit';
    }
    value(6; ValueLimit)
    {
        Caption = 'Value Limit';
    }
    value(7; LicenseRequired)
    {
        Caption = 'License Required';
    }
}
