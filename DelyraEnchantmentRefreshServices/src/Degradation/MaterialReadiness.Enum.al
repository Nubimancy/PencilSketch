namespace Nubimancy.EnchantRefresh.Degradation;

/// <summary>
/// Represents the readiness status of required materials for a refresh schedule entry.
/// </summary>
enum 60006 MaterialReadiness
{
    Extensible = true;
    Caption = 'Material Readiness';

    /// <summary>
    /// Material readiness is unknown.
    /// </summary>
    value(0; Unknown)
    {
        Caption = 'Unknown';
    }
    /// <summary>
    /// All materials are ready.
    /// </summary>
    value(1; Ready)
    {
        Caption = 'Ready';
    }
    /// <summary>
    /// Some materials are ready, some are not.
    /// </summary>
    value(2; Partial)
    {
        Caption = 'Partial';
    }
    /// <summary>
    /// Materials are not available.
    /// </summary>
    value(3; "Not Available")
    {
        Caption = 'Not Available';
    }
}
