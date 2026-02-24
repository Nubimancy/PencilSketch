namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.Supply;

/// <summary>
/// Extends NimbusSupply's ShipmentLine with living-cargo classification fields.
/// When LivingCargo is true, SpeciesCode identifies the creature species on this line.
/// LivingCargoShipmentSubscriber reads these fields when a shipment transitions to
/// InTransit and calls CreatureTransportPublisher.NotifyLivingCargoBooked(), which
/// triggers Weltina's warden preparation workflow via the integration event chain.
/// </summary>
tableextension 50040 "ShipmentLineLivingCargoExt" extends ShipmentLine
{
    fields
    {
        field(50040; LivingCargo; Boolean)
        {
            Caption = 'Living Cargo';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this shipment line carries living creatures requiring special care protocols.';
        }
        field(50041; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the creature species for this living-cargo shipment line.';
        }
    }
}
