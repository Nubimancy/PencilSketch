namespace Nubimancy.EnchantRefresh.Process;

using Nubimancy.Manufacturing.CustomOrder;

/// <summary>
/// Extends CustomOrderProcessorStrategy with the EnchantmentRefresh processor
/// for validating enchantment refresh requirements on custom orders.
/// </summary>
enumextension 60070 DelyraRefreshProcessors extends CustomOrderProcessorStrategy
{
    /// <summary>
    /// Processor that validates enchantment refresh requirements before
    /// a custom order is finalized through Delyra's refresh services.
    /// </summary>
    value(60070; EnchantmentRefresh)
    {
        Caption = 'Enchantment Refresh';
        Implementation = ICustomOrderProcessor = EnchantmentRefreshProcessor;
    }
}
