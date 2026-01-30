namespace Nubimancy.AleQuality.BarrelTracking;

enum 62000 "Barrel Status"
{
    Extensible = true;
    Caption = 'Barrel Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; InService)
    {
        Caption = 'In Service';
    }
    value(2; InTransit)
    {
        Caption = 'In Transit';
    }
    value(3; AtTavern)
    {
        Caption = 'At Tavern';
    }
    value(4; ForReenchantment)
    {
        Caption = 'For Re-enchantment';
    }
    value(5; Retired)
    {
        Caption = 'Retired';
    }
}
