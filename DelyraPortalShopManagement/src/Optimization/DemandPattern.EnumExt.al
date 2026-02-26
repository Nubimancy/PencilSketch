namespace Nubimancy.PortalShop.Optimization;

using Nubimancy.Manufacturing.Retail;

/// <summary>
/// Extends DemandPattern with portal-specific demand patterns for portal-connected
/// retail locations managed by Delyra's Portal Shop Management.
/// </summary>
enumextension 61060 DelyraPortalDemandPatterns extends DemandPattern
{
    /// <summary>
    /// Demand driven by urgent portal-based order requests requiring
    /// expedited fulfillment across the shop network.
    /// </summary>
    value(61060; PortalRushOrder)
    {
        Caption = 'Portal Rush Order';
    }
    /// <summary>
    /// Recurring demand from customers who place standing orders
    /// for delivery across dimensional portal connections.
    /// </summary>
    value(61061; CrossDimensionalStanding)
    {
        Caption = 'Cross-Dimensional Standing';
    }
}
