namespace Nubimancy.Tournament.Arena;

enum 53001 "Match Result"
{
    Extensible = true;
    Caption = 'Match Result';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Win)
    {
        Caption = 'Win';
    }
    value(2; Loss)
    {
        Caption = 'Loss';
    }
    value(3; Draw)
    {
        Caption = 'Draw';
    }
    value(4; "No Contest")
    {
        Caption = 'No Contest';
    }
    value(5; Disqualification)
    {
        Caption = 'Disqualification';
    }
}
