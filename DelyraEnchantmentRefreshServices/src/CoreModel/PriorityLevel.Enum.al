namespace Nubimancy.EnchantRefresh.CoreModel;

/// <summary>
/// Represents the priority level for enchantment refresh services.
/// Used by both refresh schedule entries and service contracts.
/// </summary>
enum 60007 PriorityLevel
{
    Extensible = true;
    Caption = 'Priority Level';

    /// <summary>
    /// Standard priority processing.
    /// </summary>
    value(0; Standard)
    {
        Caption = 'Standard';
    }
    /// <summary>
    /// High priority processing.
    /// </summary>
    value(1; High)
    {
        Caption = 'High';
    }
    /// <summary>
    /// Rush priority processing with premium charges.
    /// </summary>
    value(2; Rush)
    {
        Caption = 'Rush';
    }
}
