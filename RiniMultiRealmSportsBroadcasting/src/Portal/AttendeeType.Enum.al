namespace Nubimancy.SportsBroadcasting.Portal;

enum 55022 AttendeeType
{
    Extensible = true;
    Caption = 'Attendee Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Fighters)
    {
        Caption = 'Fighters';
    }
    value(2; Judges)
    {
        Caption = 'Judges';
    }
    value(3; "VIP")
    {
        Caption = 'VIP';
    }
    value(4; Tier1Spectators)
    {
        Caption = 'Tier 1 Spectators';
    }
    value(5; Tier2Spectators)
    {
        Caption = 'Tier 2 Spectators';
    }
    value(6; Tier3Spectators)
    {
        Caption = 'Tier 3 Spectators';
    }
    value(7; Staff)
    {
        Caption = 'Staff';
    }
}
