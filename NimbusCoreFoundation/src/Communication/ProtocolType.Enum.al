namespace Nubimancy.CoreFoundation.Communication;

enum 80006 "Protocol Type"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Magical)
    {
        Caption = 'Magical';
    }
    value(2; Physical)
    {
        Caption = 'Physical';
    }
    value(3; Scrying)
    {
        Caption = 'Scrying';
    }
    value(4; Portal)
    {
        Caption = 'Portal';
    }
}
