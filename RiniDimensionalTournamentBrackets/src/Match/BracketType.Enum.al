namespace Nubimancy.Tournament.Match;

enum 53020 BracketType
{
    Extensible = true;

    value(0; Blank)
    {
        Caption = ' ';
    }
    value(1; Winners)
    {
        Caption = 'Winners';
    }
    value(2; Losers)
    {
        Caption = 'Losers';
    }
}
