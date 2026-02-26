namespace Nubimancy.CommunityEvent.Transport;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Extends NimbusSupply's TransportMode enum with community event convoy types.
/// SharedGuildConvoy represents a jointly operated convoy shared across multiple guilds;
/// FestivalSupportCaravan represents a caravan dedicated to supplying a festival or community event.
/// </summary>
enumextension 64002 ThorinEventTransportMode extends TransportMode
{
    value(64002; SharedGuildConvoy)
    {
        Caption = 'Shared Guild Convoy';
    }
    value(64003; FestivalSupportCaravan)
    {
        Caption = 'Festival Support Caravan';
    }
}
