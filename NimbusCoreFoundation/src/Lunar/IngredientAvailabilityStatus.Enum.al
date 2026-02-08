namespace Nubimancy.CoreFoundation.Lunar;

enum 80044 IngredientAvailabilityStatus
{
    Extensible = true;
    Caption = 'Ingredient Availability Status';

    value(0; Unknown)
    {
        Caption = 'Unknown';
    }
    value(1; Available)
    {
        Caption = 'Available';
    }
    value(2; Limited)
    {
        Caption = 'Limited';
    }
    value(3; Unavailable)
    {
        Caption = 'Unavailable';
    }
    value(4; Optimal)
    {
        Caption = 'Optimal';
    }
}
