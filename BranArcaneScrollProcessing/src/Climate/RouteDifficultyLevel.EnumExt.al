namespace Nubimancy.ArcaneScroll.Climate;

using Nubimancy.Supply.Setup;

/// <summary>
/// Extends NimbusSupply's RouteDifficultyLevel enum with a difficulty level
/// specific to BranArcaneScrollProcessing: arcane interference zones that
/// disrupt scroll preservation and increase transit risk for magical cargo.
/// </summary>
enumextension 51001 BranScrollRouteDifficulty extends RouteDifficultyLevel
{
    value(51001; ArcaneInterference)
    {
        Caption = 'Arcane Interference';
    }
}
