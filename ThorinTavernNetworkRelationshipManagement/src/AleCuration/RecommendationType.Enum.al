namespace Nubimancy.TavernNetwork.AleCuration;

enum 63003 "Recommendation Type"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Add)
    {
        Caption = 'Add';
    }
    value(2; Remove)
    {
        Caption = 'Remove';
    }
    value(3; Replace)
    {
        Caption = 'Replace';
    }
    value(4; Seasonal)
    {
        Caption = 'Seasonal';
    }
}
