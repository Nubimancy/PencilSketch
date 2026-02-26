namespace Nubimancy.CaravanFestival.Consulting;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Extends NimbusSupply's TransportMode enum with a festival-specific caravan
/// transport mode. Festival caravans follow specially negotiated routes, travel
/// in larger convoys than standard land shipments, and may carry entertainment
/// goods and cultural materials subject to compliance rules.
/// </summary>
enumextension 52002 BranFestivalTransportMode extends TransportMode
{
    value(52002; FestivalCaravan)
    {
        Caption = 'Festival Caravan';
    }
}
