namespace Nubimancy.SportsBroadcasting.Promotion;

enum 55010 CampaignType
{
    Extensible = true;
    Caption = 'Campaign Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; SeasonTicket)
    {
        Caption = 'Season Ticket';
    }
    value(2; EventPromotion)
    {
        Caption = 'Event Promotion';
    }
    value(3; PeakChampionship)
    {
        Caption = 'Peak Championship';
    }
    value(4; RivalrySpotlight)
    {
        Caption = 'Rivalry Spotlight';
    }
    value(5; FighterFeature)
    {
        Caption = 'Fighter Feature';
    }
    value(6; LoyaltyProgram)
    {
        Caption = 'Loyalty Program';
    }
    value(7; TavernWatchParty)
    {
        Caption = 'Tavern Watch Party';
    }
}
