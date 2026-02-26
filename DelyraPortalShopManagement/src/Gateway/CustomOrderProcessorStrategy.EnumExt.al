namespace Nubimancy.PortalShop.Gateway;

using Nubimancy.Manufacturing.CustomOrder;

/// <summary>
/// Extends CustomOrderProcessorStrategy with the PortalDelivery processor
/// for validating portal delivery requirements on custom orders.
/// </summary>
enumextension 61070 DelyraPortalProcessors extends CustomOrderProcessorStrategy
{
    /// <summary>
    /// Processor that validates portal delivery requirements before
    /// a custom order is finalized through Delyra's portal shop network.
    /// </summary>
    value(61070; PortalDelivery)
    {
        Caption = 'Portal Delivery';
        Implementation = ICustomOrderProcessor = PortalDeliveryProcessor;
    }
}
