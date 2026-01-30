namespace Nubimancy.TavernNetwork.TavernProfile;

enum 63003 "Clientele Demographic"
{
    Extensible = true;
    Caption = 'Clientele Demographic';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Laborers)
    {
        Caption = 'Laborers';
    }
    value(2; Merchants)
    {
        Caption = 'Merchants';
    }
    value(3; Academics)
    {
        Caption = 'Academics';
    }
    value(4; Nobility)
    {
        Caption = 'Nobility';
    }
    value(5; Travelers)
    {
        Caption = 'Travelers';
    }
    value(6; Military)
    {
        Caption = 'Military';
    }
    value(7; Mixed)
    {
        Caption = 'Mixed';
    }
}
