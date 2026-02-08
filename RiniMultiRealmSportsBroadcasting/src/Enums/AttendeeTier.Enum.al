namespace Nubimancy.SportsBroadcasting.Enums;

enum 55055 AttendeeTier
{
    Extensible = true;
    Caption = 'Attendee Tier';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Fighter)
    {
        Caption = 'Fighter';
    }
    value(2; Judge)
    {
        Caption = 'Judge';
    }
    value(3; VIP)
    {
        Caption = 'VIP';
    }
    value(4; SeasonTicketHolder)
    {
        Caption = 'Season Ticket Holder';
    }
    value(5; LoyaltyMember)
    {
        Caption = 'Loyalty Member';
    }
    value(6; GeneralPublic)
    {
        Caption = 'General Public';
    }
}
