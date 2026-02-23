namespace Nubimancy.EnchantRefresh.BulkInstitutional;

enum 60013 InstitutionalAccountStatus
{
    Extensible = true;
    Caption = 'Institutional Account Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Active)
    {
        Caption = 'Active';
    }
    value(2; OnHold)
    {
        Caption = 'On Hold';
    }
    value(3; Closed)
    {
        Caption = 'Closed';
    }
}
