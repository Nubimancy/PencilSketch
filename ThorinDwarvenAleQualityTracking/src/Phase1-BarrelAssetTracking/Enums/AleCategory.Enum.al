namespace Nubimancy.AleQuality.AleType;

enum 62001 "Ale Category"
{
    Extensible = true;
    Caption = 'Ale Category';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Traditional)
    {
        Caption = 'Traditional';
    }
    value(2; Herbal)
    {
        Caption = 'Herbal';
    }
    value(3; FireBrewed)
    {
        Caption = 'Fire-Brewed';
    }
    value(4; IceAle)
    {
        Caption = 'Ice Ale';
    }
    value(5; Alchemical)
    {
        Caption = 'Alchemical';
    }
    value(6; Seasonal)
    {
        Caption = 'Seasonal';
    }
    value(7; LimitedEdition)
    {
        Caption = 'Limited Edition';
    }
}
