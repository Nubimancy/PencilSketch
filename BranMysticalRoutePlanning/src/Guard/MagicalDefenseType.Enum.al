namespace Nubimancy.MysticalRoute.Guard;

/// <summary>
/// Classifies the type of magical defense deployed with a shipment guard assignment.
/// Used on ShipmentGuardAssignment to document the protective enchantments
/// accompanying each guard alongside their personnel role.
/// </summary>
enum 50018 MagicalDefenseType
{
    Extensible = true;

    value(0; None)
    {
        Caption = 'None';
    }
    value(1; ArcaneShield)
    {
        Caption = 'Arcane Shield';
    }
    value(2; WardingRune)
    {
        Caption = 'Warding Rune';
    }
    value(3; BindingCircle)
    {
        Caption = 'Binding Circle';
    }
    value(4; CurseDeflection)
    {
        Caption = 'Curse Deflection';
    }
    value(5; InvisibilityCloak)
    {
        Caption = 'Invisibility Cloak';
    }
}
