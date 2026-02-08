namespace Nubimancy.CoreFoundation.Lunar;

enum 80042 LunarEventType
{
    Extensible = true;
    Caption = 'Lunar Event Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Conjunction)
    {
        Caption = 'Conjunction';
    }
    value(2; Eclipse)
    {
        Caption = 'Eclipse';
    }
    value(3; DualFullMoon)
    {
        Caption = 'Dual Full Moon';
    }
    value(4; DualNewMoon)
    {
        Caption = 'Dual New Moon';
    }
}
