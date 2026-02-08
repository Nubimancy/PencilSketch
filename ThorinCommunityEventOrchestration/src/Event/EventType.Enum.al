namespace Nubimancy.CommunityEvent.Event;

enum 64020 EventType
{
    Extensible = true;
    Caption = 'Event Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Tournament)
    {
        Caption = 'Tournament';
    }
    value(2; Festival)
    {
        Caption = 'Festival';
    }
    value(3; Celebration)
    {
        Caption = 'Celebration';
    }
    value(4; Corporate)
    {
        Caption = 'Corporate';
    }
    value(5; Diplomatic)
    {
        Caption = 'Diplomatic';
    }
    value(6; Other)
    {
        Caption = 'Other';
    }
}
