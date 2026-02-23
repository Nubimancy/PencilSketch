namespace Nubimancy.EnchantRefresh.BulkInstitutional;

enum 60012 InstitutionalAccountType
{
    Extensible = true;
    Caption = 'Institutional Account Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; GovernmentBody)
    {
        Caption = 'Government Body';
    }
    value(2; MagesGuild)
    {
        Caption = 'Mages Guild';
    }
    value(3; Academy)
    {
        Caption = 'Academy';
    }
    value(4; MilitaryOrder)
    {
        Caption = 'Military Order';
    }
    value(5; TradingHouse)
    {
        Caption = 'Trading House';
    }
}
