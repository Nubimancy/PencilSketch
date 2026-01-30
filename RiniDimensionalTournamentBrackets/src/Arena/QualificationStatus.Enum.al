namespace Nubimancy.Tournament.Arena;

enum 53002 "Qualification Status"
{
    Extensible = true;
    Caption = 'Qualification Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Unranked)
    {
        Caption = 'Unranked';
    }
    value(2; Qualifying)
    {
        Caption = 'Qualifying';
    }
    value(3; Qualified)
    {
        Caption = 'Qualified';
    }
    value(4; Champion)
    {
        Caption = 'Champion';
    }
}
