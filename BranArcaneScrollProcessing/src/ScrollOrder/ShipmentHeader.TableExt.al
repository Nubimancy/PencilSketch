namespace Nubimancy.ArcaneScroll.ScrollOrder;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Extends NimbusSupply's ShipmentHeader with scroll-specific fields for
/// BranArcaneScrollProcessing. Tracks whether scroll items on the shipment
/// require preservation magic, the scroll type for handling rules, and
/// whether a climate compatibility check has been completed for the route.
/// </summary>
tableextension 51040 BranScrollShipmentHeader extends ShipmentHeader
{
    fields
    {
        field(51040; ScrollPreservationRequired; Boolean)
        {
            Caption = 'Scroll Preservation Required';
            DataClassification = CustomerContent;
        }
        field(51041; ScrollType; Code[20])
        {
            Caption = 'Scroll Type';
            DataClassification = CustomerContent;
        }
        field(51042; ClimateCompatibilityChecked; Boolean)
        {
            Caption = 'Climate Compatibility Checked';
            DataClassification = CustomerContent;
        }
    }
}
