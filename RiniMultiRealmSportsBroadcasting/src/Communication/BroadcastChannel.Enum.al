namespace Nubimancy.SportsBroadcasting.Communication;

enum 55002 BroadcastChannel
{
    Extensible = true;
    Caption = 'Broadcast Channel';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; ScrollNetwork)
    {
        Caption = 'Scroll Network';
    }
    value(2; MagicalCommunication)
    {
        Caption = 'Magical Communication';
    }
    value(3; TavernAnnouncements)
    {
        Caption = 'Tavern Announcements';
    }
    value(4; PublicCrier)
    {
        Caption = 'Public Crier';
    }
    value(5; CrystalBroadcasting)
    {
        Caption = 'Crystal Broadcasting';
    }
}
