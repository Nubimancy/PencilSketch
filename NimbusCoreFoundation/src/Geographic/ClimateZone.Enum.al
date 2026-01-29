namespace Nubimancy.CoreFoundation.Geographic;

enum 80000 "Climate Zone"
{
    Extensible = true;
    Caption = 'Climate Zone';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Arctic)
    {
        Caption = 'Arctic';
    }
    value(2; SubArctic)
    {
        Caption = 'Sub-Arctic';
    }
    value(3; Temperate)
    {
        Caption = 'Temperate';
    }
    value(4; Subtropical)
    {
        Caption = 'Subtropical';
    }
    value(5; Tropical)
    {
        Caption = 'Tropical';
    }
    value(6; Arid)
    {
        Caption = 'Arid';
    }
    value(7; Desert)
    {
        Caption = 'Desert';
    }
    value(8; Mediterranean)
    {
        Caption = 'Mediterranean';
    }
    value(9; Coastal)
    {
        Caption = 'Coastal';
    }
}
