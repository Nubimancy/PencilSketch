namespace Nubimancy.EnchantRefresh.CoreModel;

enum 60002 "Potency Status"
{
    Extensible = true;
    Caption = 'Potency Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Fresh)
    {
        Caption = 'Fresh';
    }
    value(2; Good)
    {
        Caption = 'Good';
    }
    value(3; Declining)
    {
        Caption = 'Declining';
    }
    value(4; NearExpiry)
    {
        Caption = 'Near Expiry';
    }
    value(5; Expired)
    {
        Caption = 'Expired';
    }
}
