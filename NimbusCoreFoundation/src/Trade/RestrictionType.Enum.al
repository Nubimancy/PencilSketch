namespace Nubimancy.CoreFoundation.Trade;

enum 80010 "Restriction Type"
{
    Extensible = true;
    Caption = 'Restriction Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Prohibited)
    {
        Caption = 'Prohibited';
    }
    value(2; PermitRequired)
    {
        Caption = 'Permit Required';
    }
    value(3; QuantityLimited)
    {
        Caption = 'Quantity Limited';
    }
    value(4; WarningOnly)
    {
        Caption = 'Warning Only';
    }
    value(5; EthicalBlock)
    {
        Caption = 'Ethical Block';
    }
}
