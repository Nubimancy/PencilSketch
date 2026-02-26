namespace Nubimancy.MultiPlanar.Stability;

using Nubimancy.Manufacturing.CustomOrder;

/// <summary>
/// Extends CustomOrderProcessorStrategy with the DimensionalStability processor
/// for validating dimensional stability requirements on custom orders.
/// </summary>
enumextension 59070 DelyraWorkCenterProcessors extends CustomOrderProcessorStrategy
{
    /// <summary>
    /// Processor that validates dimensional stability requirements before
    /// a custom order is finalized through a multiplanar work center.
    /// </summary>
    value(59070; DimensionalStability)
    {
        Caption = 'Dimensional Stability';
        Implementation = ICustomOrderProcessor = DimensionalStabilityProcessor;
    }
}
