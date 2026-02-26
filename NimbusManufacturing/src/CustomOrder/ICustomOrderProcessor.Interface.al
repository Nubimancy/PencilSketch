namespace Nubimancy.Manufacturing.CustomOrder;

/// <summary>
/// Implemented by extensions that provide custom order processing logic.
/// NimbusManufacturing fans out to all registered CustomOrderProcessor enum values
/// when a CustomOrder is finalized. Extensions register by extending CustomOrderProcessor.
/// </summary>
interface ICustomOrderProcessor
{
    /// <summary>
    /// Called when a CustomOrder is being finalized. Return false to block finalization.
    /// </summary>
    procedure ProcessOrder(var CustomOrder: Record CustomOrder): Boolean;
    /// <summary>Returns a display name for this processor (used in error messages).</summary>
    procedure GetProcessorName(): Text[50];
}
