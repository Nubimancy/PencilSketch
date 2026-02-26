namespace Nubimancy.SportsBroadcasting.Integration;

using Nubimancy.Exhibition.Event;

/// <summary>
/// Extends ExhibitionEventType with broadcast-specific event types for live tournament
/// coverage and multi-realm simulcast scheduling.
/// </summary>
enumextension 55010 RiniExhibitionEventTypes extends ExhibitionEventType
{
    value(55010; LiveTournamentBroadcast)
    {
        Caption = 'Live Tournament Broadcast';
    }
    value(55011; MultiRealmSimulcast)
    {
        Caption = 'Multi-Realm Simulcast';
    }
}
