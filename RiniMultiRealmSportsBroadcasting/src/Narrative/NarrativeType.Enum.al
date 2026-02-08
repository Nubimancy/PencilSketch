namespace Nubimancy.SportsBroadcasting.Narrative;

enum 55030 NarrativeType
{
    Extensible = true;
    Caption = 'Narrative Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Rivalry)
    {
        Caption = 'Rivalry';
    }
    value(2; ChampionshipRace)
    {
        Caption = 'Championship Race';
    }
    value(3; UnderdogStory)
    {
        Caption = 'Underdog Story';
    }
    value(4; ComebackJourney)
    {
        Caption = 'Comeback Journey';
    }
    value(5; VeteranLegacy)
    {
        Caption = 'Veteran Legacy';
    }
    value(6; RisingStar)
    {
        Caption = 'Rising Star';
    }
    value(7; HistoricMoment)
    {
        Caption = 'Historic Moment';
    }
    value(8; Team/arenaPride)
    {
        Caption = 'Team/Arena Pride';
    }
}
