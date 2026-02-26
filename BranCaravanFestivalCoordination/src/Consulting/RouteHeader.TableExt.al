namespace Nubimancy.CaravanFestival.Consulting;

using Nubimancy.Supply.Route;

/// <summary>
/// Extends NimbusSupply's RouteHeader with festival coordination fields for
/// BranCaravanFestivalCoordination. Links routes to festival events, enables
/// dedicated festival routing logic, and tracks the size of the merchant network
/// travelling the route for capacity and logistics planning.
/// </summary>
tableextension 52040 BranFestivalRouteHeader extends RouteHeader
{
    fields
    {
        field(52040; FestivalCode; Code[20])
        {
            Caption = 'Festival Code';
            DataClassification = CustomerContent;
        }
        field(52041; FestivalRouteEnabled; Boolean)
        {
            Caption = 'Festival Route Enabled';
            DataClassification = CustomerContent;
        }
        field(52042; MerchantNetworkSize; Integer)
        {
            Caption = 'Merchant Network Size';
            DataClassification = CustomerContent;
        }
    }
}
