namespace Nubimancy.Manufacturing.CustomOrder;

/// <summary>
/// Extensible enum for custom order processing strategies.
/// Hero PTEs extend this enum to inject custom processing into NimbusManufacturing's
/// order finalization flow without requiring NimbusManufacturing to know about them.
/// </summary>
enum 83070 CustomOrderProcessorStrategy implements ICustomOrderProcessor
{
    Extensible = true;

    value(0; Standard)
    {
        Caption = 'Standard';
        Implementation = ICustomOrderProcessor = StandardOrderProcessor;
    }
}
