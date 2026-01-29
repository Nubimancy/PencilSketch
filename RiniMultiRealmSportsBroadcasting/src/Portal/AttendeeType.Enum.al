namespace Nubimancy.SportsBroadcasting.Portal;

enum 55022 "Attendee Type"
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
    value(4; "Tier 1 Spectators")
    {
        Caption = 'Tier 1 Spectators';
    }
    value(5; "Tier 2 Spectators")
    {
        Caption = 'Tier 2 Spectators';
    }
    value(6; "Tier 3 Spectators")
    {
        Caption = 'Tier 3 Spectators';
    }
    value(7; Staff)
    {
        Caption = 'Staff';
    }
}
