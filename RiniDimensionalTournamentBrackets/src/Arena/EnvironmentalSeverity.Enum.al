namespace Nubimancy.Tournament.Arena;

enum 53003 "Environmental Severity"
{
    Extensible = true;
    Caption = 'Environmental Severity';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Normal)
    {
        Caption = 'Normal';
    }
    value(2; Elevated)
    {
        Caption = 'Elevated';
    }
    value(3; Hazardous)
    {
        Caption = 'Hazardous';
    }
    value(4; Dangerous)
    {
        Caption = 'Dangerous';
    }
    value(5; Extreme)
    {
        Caption = 'Extreme';
    }
}
