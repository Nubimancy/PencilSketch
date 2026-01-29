namespace Nubimancy.SportsBroadcasting.Communication;

enum 55002 "Broadcast Channel"
{
    Extensible = true;
    Caption = 'Broadcast Channel';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Scroll Network")
    {
        Caption = 'Scroll Network';
    }
    value(2; "Magical Communication")
    {
        Caption = 'Magical Communication';
    }
    value(3; "Tavern Announcements")
    {
        Caption = 'Tavern Announcements';
    }
    value(4; "Public Crier")
    {
        Caption = 'Public Crier';
    }
    value(5; "Crystal Broadcasting")
    {
        Caption = 'Crystal Broadcasting';
    }
}
