namespace Nubimancy.CoreFoundation.Lunar;

enum 80022 "Business Impact Type"
{
    Extensible = true;
    Caption = 'Business Impact Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; RouteDanger)
    {
        Caption = 'Route Danger';
    }
    value(2; IngredientAvailability)
    {
        Caption = 'Ingredient Availability';
    }
    value(3; AlchemicalTiming)
    {
        Caption = 'Alchemical Timing';
    }
    value(4; CreatureBehavior)
    {
        Caption = 'Creature Behavior';
    }
    value(5; MagicalPotency)
    {
        Caption = 'Magical Potency';
    }
}
