namespace Nubimancy.TavernNetwork.TavernProfile;

enum 63000 "Preference Type"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Historical)
    {
        Caption = 'Historical';
    }
    value(2; Recommended)
    {
        Caption = 'Recommended';
    }
    value(3; Excluded)
    {
        Caption = 'Excluded';
    }
}
