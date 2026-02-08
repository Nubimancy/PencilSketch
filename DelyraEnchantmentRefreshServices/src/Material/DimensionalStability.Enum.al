namespace Nubimancy.EnchantRefresh.Material;

/// <summary>
/// Represents the dimensional stability classification of materials and BOM components.
/// Used to track how stable materials are across dimensional boundaries.
/// </summary>
enum 60009 DimensionalStability
{
    Extensible = true;
    Caption = 'Dimensional Stability';

    /// <summary>
    /// Material is stable across dimensional boundaries.
    /// </summary>
    value(0; Stable)
    {
        Caption = 'Stable';
    }
    /// <summary>
    /// Material is sensitive to dimensional changes.
    /// </summary>
    value(1; Sensitive)
    {
        Caption = 'Sensitive';
    }
    /// <summary>
    /// Material is volatile and unstable across dimensional boundaries.
    /// </summary>
    value(2; Volatile)
    {
        Caption = 'Volatile';
    }
}
