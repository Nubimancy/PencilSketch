namespace Nubimancy.EnchantRefresh.CoreModel;

enum 60001 "Degradation Level"
{
    Extensible = true;
    Caption = 'Degradation Level';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Full)
    {
        Caption = 'Full';
    }
    value(2; Moderate)
    {
        Caption = 'Moderate';
    }
    value(3; Low)
    {
        Caption = 'Low';
    }
    value(4; Critical)
    {
        Caption = 'Critical';
    }
    value(5; Failed)
    {
        Caption = 'Failed';
    }
}
