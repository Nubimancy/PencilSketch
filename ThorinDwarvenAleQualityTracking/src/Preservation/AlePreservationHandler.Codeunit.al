namespace Nubimancy.AleQuality.Preservation;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Implements ICargoSpecialHandler for enchanted barrel shipment lines.
/// Called by NimbusSupply during shipment line confirmation whenever the
/// CargoSpecialHandler enum value is EnchantedBarrel. Issues a warning when
/// PreservationExpiryDate is before OptimalDeliveryWindowEnd so that the
/// operator can act before quality is compromised; confirmation is not blocked.
///
/// PreservationExpiryDate and OptimalDeliveryWindowEnd are fields added by
/// ThorinDwarvenAleQualityTracking's tableextension 62040 on NimbusSupply's
/// ShipmentLine table and are therefore accessible within this extension
/// without an additional dependency.
/// </summary>
codeunit 62071 AlePreservationHandler implements ICargoSpecialHandler
{
    /// <summary>
    /// Validates ale preservation timing for a shipment line.
    /// Issues a warning if PreservationExpiryDate falls before OptimalDeliveryWindowEnd,
    /// indicating the enchantment may expire before the ale reaches its destination
    /// in peak condition. Always returns true — this is a warning, not a blocker.
    /// </summary>
    procedure ValidateCargo(var ShipmentLine: Record ShipmentLine): Boolean
    begin
        if (ShipmentLine.PreservationExpiryDate <> 0D) and
           (ShipmentLine.OptimalDeliveryWindowEnd <> 0D) and
           (ShipmentLine.PreservationExpiryDate < ShipmentLine.OptimalDeliveryWindowEnd)
        then
            Message('Warning: preservation enchantment may expire before optimal delivery window for line %1.', ShipmentLine."Line No.");
        exit(true);
    end;

    /// <summary>
    /// Returns the display name for this handler, used in NimbusSupply error messages.
    /// </summary>
    procedure GetHandlerName(): Text[50]
    begin
        exit('Ale Preservation');
    end;
}
