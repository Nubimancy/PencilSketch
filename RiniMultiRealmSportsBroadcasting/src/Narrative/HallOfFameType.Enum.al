namespace Nubimancy.SportsBroadcasting.Narrative;

enum 55033 HallofFameType
{
    Extensible = true;
    Caption = 'Hall of Fame Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; FighterLegend)
    {
        Caption = 'Fighter Legend';
    }
    value(2; LegendaryMatch)
    {
        Caption = 'Legendary Match';
    }
    value(3; ChampionshipRecord)
    {
        Caption = 'Championship Record';
    }
    value(4; HistoricMoment)
    {
        Caption = 'Historic Moment';
    }
    value(5; ArenaAchievement)
    {
        Caption = 'Arena Achievement';
    }
}
