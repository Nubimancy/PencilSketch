namespace Nubimancy.PatronAuction.Patronage;

enum 57006 InstallmentFrequency
{
    Extensible = true;
    Caption = 'Installment Frequency';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Monthly)
    {
        Caption = 'Monthly';
    }
    value(2; Quarterly)
    {
        Caption = 'Quarterly';
    }
    value(3; Annually)
    {
        Caption = 'Annually';
    }
    value(4; OneTime)
    {
        Caption = 'One-Time';
    }
}
