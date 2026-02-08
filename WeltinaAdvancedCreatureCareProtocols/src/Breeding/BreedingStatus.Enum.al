namespace Weltina.CreatureCare.Breeding;

/// <summary>
/// Status of a breeding program record through its lifecycle.
/// Tracks progression from planning through successful hatching or failure.
/// </summary>
enum 56010 BreedingStatus
{
    Extensible = true;

    /// <summary>
    /// Breeding pair identified and planned but not yet paired
    /// </summary>
    value(0; Planned)
    {
        Caption = 'Planned';
    }

    /// <summary>
    /// Creatures have been paired for breeding
    /// </summary>
    value(1; Mated)
    {
        Caption = 'Mated';
    }

    /// <summary>
    /// Eggs laid or gestation in progress
    /// </summary>
    value(2; Gestating)
    {
        Caption = 'Gestating';
    }

    /// <summary>
    /// Offspring successfully hatched
    /// </summary>
    value(3; Hatched)
    {
        Caption = 'Hatched';
    }

    /// <summary>
    /// Breeding attempt failed (no viable offspring)
    /// </summary>
    value(4; Failed)
    {
        Caption = 'Failed';
    }
}
