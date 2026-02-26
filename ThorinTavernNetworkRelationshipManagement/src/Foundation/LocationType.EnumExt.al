namespace Nubimancy.TavernNetwork.Foundation;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Extends NimbusSupply's LocationType enum with tavern network location types.
/// CaskwardenHub designates a hub managed by a Caskwarden for distribution coordination;
/// TavernDistributionPoint designates a tavern that receives direct deliveries from the network.
/// </summary>
enumextension 63001 ThorinLocationTypes extends LocationType
{
    value(63001; CaskwardenHub)
    {
        Caption = 'Caskwarden Hub';
    }
    value(63002; TavernDistributionPoint)
    {
        Caption = 'Tavern Distribution Point';
    }
}
