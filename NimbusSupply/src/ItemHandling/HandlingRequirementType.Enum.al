namespace Nimbus.Supply.ItemHandling;

/// <summary>
/// Handling Requirement Type - types of special handling needed for items
/// </summary>
enum 81000 HandlingRequirementType
{
    Extensible = true;

    value(0; None)
    {
        Caption = 'None';
    }
    value(1; Temperature)
    {
        Caption = 'Temperature Control';
    }
    value(2; MagicalNullification)
    {
        Caption = 'Magical Nullification';
    }
    value(3; TemporalStasis)
    {
        Caption = 'Temporal Stasis';
    }
    value(4; LightProtection)
    {
        Caption = 'Light Protection';
    }
    value(5; Pressurized)
    {
        Caption = 'Pressurized';
    }
    value(6; MagicalAmplification)
    {
        Caption = 'Magical Amplification';
    }
    value(7; Isolation)
    {
        Caption = 'Isolation';
    }
    value(8; LiveCargo)
    {
        Caption = 'Live Cargo';
    }
}
