namespace Nubimancy.CoreFoundation.Trade;

enum 80011 "Restriction Severity"
{
    Extensible = true;
    Caption = 'Restriction Severity';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Critical)
    {
        Caption = 'Critical';
    }
    value(2; High)
    {
        Caption = 'High';
    }
    value(3; Medium)
    {
        Caption = 'Medium';
    }
    value(4; Low)
    {
        Caption = 'Low';
    }
    value(5; Informational)
    {
        Caption = 'Informational';
    }
}
