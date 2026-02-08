namespace Nubimancy.Tournament.Structure;

enum 53010 BracketFormat
{
    Extensible = true;

    value(0; Blank)
    {
        Caption = ' ';
    }
    value(1; SingleElimination)
    {
        Caption = 'Single Elimination';
    }
    value(2; DoubleElimination)
    {
        Caption = 'Double Elimination';
    }
    value(3; RoundRobin)
    {
        Caption = 'Round Robin';
    }
}
