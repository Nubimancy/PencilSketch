namespace Nubimancy.TavernNetwork.CaskwardenHub;

using Nubimancy.Supply.Route;

/// <summary>
/// Extends NimbusSupply's RouteHeader with Caskwarden hub and tavern network routing fields.
/// CaskwardenHubCode ties each route to its owning hub; TavernNetworkCode groups routes by
/// network; PreservationRouteOptimized flags routes that have been optimised for minimum
/// enchantment degradation in transit.
/// </summary>
tableextension 63040 ThorinTavernRouteHeader extends RouteHeader
{
    fields
    {
        field(63040; CaskwardenHubCode; Code[20])
        {
            Caption = 'Caskwarden Hub Code';
            DataClassification = CustomerContent;
        }
        field(63041; TavernNetworkCode; Code[20])
        {
            Caption = 'Tavern Network Code';
            DataClassification = CustomerContent;
        }
        field(63042; PreservationRouteOptimized; Boolean)
        {
            Caption = 'Preservation Route Optimized';
            DataClassification = CustomerContent;
        }
    }
}
