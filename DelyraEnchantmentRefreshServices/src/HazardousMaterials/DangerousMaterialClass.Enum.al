namespace Nubimancy.EnchantRefresh.HazardousMaterials;

enum 60018 DangerousMaterialClass
{
    Extensible = true;
    Caption = 'Dangerous Material Class';

    value(0; Inert)
    {
        Caption = 'Inert';
    }
    value(1; MildlyUnstable)
    {
        Caption = 'Mildly Unstable';
    }
    value(2; Volatile)
    {
        Caption = 'Volatile';
    }
    value(3; ExtremeDanger)
    {
        Caption = 'Extreme Danger';
    }
    value(4; ContainedCurse)
    {
        Caption = 'Contained Curse';
    }
}
