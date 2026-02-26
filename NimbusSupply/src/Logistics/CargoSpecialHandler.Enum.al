namespace Nubimancy.Supply.Logistics;

/// <summary>
/// Extensible enum for special cargo handling strategies.
/// Hero PTEs extend this enum to inject custom cargo validation into NimbusSupply's
/// shipment confirmation flow without requiring NimbusSupply to know about them.
/// </summary>
enum 81070 CargoSpecialHandler implements ICargoSpecialHandler
{
    Extensible = true;

    value(0; Standard)
    {
        Caption = 'Standard';
        Implementation = ICargoSpecialHandler = StandardCargoHandler;
    }
}
