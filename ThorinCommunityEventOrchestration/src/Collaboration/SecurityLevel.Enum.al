namespace Nubimancy.CommunityEvent.Collaboration;

enum 64010 SecurityLevel
{
    Extensible = true;
    Caption = 'Security Level';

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
