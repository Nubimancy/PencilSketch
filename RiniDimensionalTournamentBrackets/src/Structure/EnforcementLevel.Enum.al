namespace Nubimancy.Tournament.Structure;

enum 53012 EnforcementLevel
{
    Extensible = true;

    value(0; Blank)
    {
        Caption = ' ';
    }
    value(1; Advisory)
    {
        Caption = 'Advisory';
    }
    value(2; Mandatory)
    {
        Caption = 'Mandatory';
    }
    value(3; Disqualifying)
    {
        Caption = 'Disqualifying';
    }
}
