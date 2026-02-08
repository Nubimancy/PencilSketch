namespace Nubimancy.CoreFoundation.Lunar;

enum 80043 BusinessImpactSeverity
{
    Extensible = true;
    Caption = 'Business Impact Severity';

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
    value(4; Critical)
    {
        Caption = 'Critical';
    }
}
