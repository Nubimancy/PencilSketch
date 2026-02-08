namespace Nubimancy.CommunityEvent.Transport;

enum 64000 "Transport Security Level"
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
    value(4; VeryHigh)
    {
        Caption = 'Very High';
    }
}
