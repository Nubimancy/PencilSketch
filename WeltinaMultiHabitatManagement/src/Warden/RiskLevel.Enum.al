namespace Nubimancy.MultiHabitat.Warden;

enum 58004 RiskLevel
{
    Extensible = true;
    Caption = 'Risk Level';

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
