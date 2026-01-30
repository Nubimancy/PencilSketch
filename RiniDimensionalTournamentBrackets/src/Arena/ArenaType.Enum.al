namespace Nubimancy.Tournament.Arena;

enum 53000 "Arena Type"
{
    Extensible = true;
    Caption = 'Arena Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Sea)
    {
        Caption = 'Sea';
    }
    value(2; Underground)
    {
        Caption = 'Underground';
    }
    value(3; Volcanic)
    {
        Caption = 'Volcanic';
    }
    value(4; Desert)
    {
        Caption = 'Desert';
    }
    value(5; Mountain)
    {
        Caption = 'Mountain';
    }
}
