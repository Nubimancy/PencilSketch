namespace Nubimancy.Tournament.Match;

enum 53021 SlotStatus
{
    Extensible = true;

    value(0; Blank)
    {
        Caption = ' ';
    }
    value(1; Pending)
    {
        Caption = 'Pending';
    }
    value(2; InProgress)
    {
        Caption = 'In Progress';
    }
    value(3; Completed)
    {
        Caption = 'Completed';
    }
    value(4; Eliminated)
    {
        Caption = 'Eliminated';
    }
    value(5; Bye)
    {
        Caption = 'Bye';
    }
}
