namespace Nubimancy.EnchantRefresh.CoreModel;

enum 60003 "Enchant Contract Status"
{
    Extensible = true;
    Caption = 'Contract Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Draft)
    {
        Caption = 'Draft';
    }
    value(2; Active)
    {
        Caption = 'Active';
    }
    value(3; Suspended)
    {
        Caption = 'Suspended';
    }
    value(4; Expired)
    {
        Caption = 'Expired';
    }
    value(5; Renewed)
    {
        Caption = 'Renewed';
    }
}
