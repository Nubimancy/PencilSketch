namespace Nubimancy.Tournament.Exhibition;

enum 53050 ExhibitionType
{
    Extensible = true;
    Caption = 'Exhibition Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; CrossArenaChampion)
    {
        Caption = 'Cross-Arena Champion';
    }
    value(2; CulturalFestival)
    {
        Caption = 'Cultural Festival';
    }
    value(3; Charity)
    {
        Caption = 'Charity';
    }
    value(4; CorporateSponsored)
    {
        Caption = 'Corporate Sponsored';
    }
}
