namespace Nubimancy.EnchantRefresh.CoreModel;

enum 60000 "Refresh Method"
{
    Extensible = true;
    Caption = 'Refresh Method';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; SimpleRenewal)
    {
        Caption = 'Simple Renewal';
    }
    value(2; EnhancedRefresh)
    {
        Caption = 'Enhanced Refresh';
    }
    value(3; FullReenchantment)
    {
        Caption = 'Full Reenchantment';
    }
}
