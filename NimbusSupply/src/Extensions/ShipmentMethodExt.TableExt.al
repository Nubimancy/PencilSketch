namespace Nimbus.Supply.Extensions;

using Nimbus.Supply.RoutePlanning;

/// <summary>
/// Extends BC's Shipment Method table with Nimbus Supply fields
/// </summary>
tableextension 81002 ShipmentMethodExt extends "Shipment Method"
{
    fields
    {
        field(81000; NIMTransportMethod; Enum TransportMethod)
        {
            Caption = 'Transport Method';
            DataClassification = CustomerContent;
        }
        field(81001; NIMSupportsPortalGateway; Boolean)
        {
            Caption = 'Supports Portal Gateway';
            DataClassification = CustomerContent;
        }
        field(81002; NIMSupportsClimateControl; Boolean)
        {
            Caption = 'Supports Climate Control';
            DataClassification = CustomerContent;
        }
        field(81003; NIMMagicalPreservationCapable; Boolean)
        {
            Caption = 'Magical Preservation Capable';
            DataClassification = CustomerContent;
        }
        field(81004; NIMEstimatedTransitDays; Integer)
        {
            Caption = 'Estimated Transit Days';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
    }
}
