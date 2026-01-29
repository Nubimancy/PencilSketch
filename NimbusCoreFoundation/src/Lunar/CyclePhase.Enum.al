namespace Nubimancy.CoreFoundation.Lunar;

enum 80021 "Cycle Phase"
{
    Extensible = true;
    Caption = 'Cycle Phase';

    value(0; New)
    {
        Caption = 'New';
    }
    value(1; WaxingCrescent)
    {
        Caption = 'Waxing Crescent';
    }
    value(2; FirstQuarter)
    {
        Caption = 'First Quarter';
    }
    value(3; WaxingGibbous)
    {
        Caption = 'Waxing Gibbous';
    }
    value(4; Full)
    {
        Caption = 'Full';
    }
    value(5; WaningGibbous)
    {
        Caption = 'Waning Gibbous';
    }
    value(6; LastQuarter)
    {
        Caption = 'Last Quarter';
    }
    value(7; WaningCrescent)
    {
        Caption = 'Waning Crescent';
    }
}
