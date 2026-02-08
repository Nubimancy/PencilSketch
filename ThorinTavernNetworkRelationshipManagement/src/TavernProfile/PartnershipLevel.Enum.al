namespace Nubimancy.TavernNetwork.TavernProfile;

enum 63000 PartnershipLevel
{
    Extensible = true;
    Caption = 'Partnership Level';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Basic)
    {
        Caption = 'Basic';
    }
    value(2; Curated)
    {
        Caption = 'Curated';
    }
    value(3; Premium)
    {
        Caption = 'Premium';
    }
}
