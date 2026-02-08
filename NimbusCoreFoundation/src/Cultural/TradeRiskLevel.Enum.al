namespace Nubimancy.CoreFoundation.Cultural;

enum 80008 "Trade Risk Level"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Low)
    {
        Caption = 'Low';
    }
    value(2; Medium)
    {
        Caption = 'Medium';
    }
    value(3; High)
    {
        Caption = 'High';
    }
    value(4; Extreme)
    {
        Caption = 'Extreme';
    }
}
