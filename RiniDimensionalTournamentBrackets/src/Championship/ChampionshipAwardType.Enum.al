namespace Nubimancy.Tournament.Championship;

enum 53051 ChampionshipAwardType
{
    Extensible = true;
    Caption = 'Championship Award Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Belt)
    {
        Caption = 'Belt';
    }
    value(2; Purse)
    {
        Caption = 'Purse';
    }
    value(3; Trophy)
    {
        Caption = 'Trophy';
    }
    value(4; HonoraryTitle)
    {
        Caption = 'Honorary Title';
    }
}
