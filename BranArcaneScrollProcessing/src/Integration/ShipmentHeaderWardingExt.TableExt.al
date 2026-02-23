namespace Nubimancy.ArcaneScroll.Integration;

using Microsoft.Sales.Shipment;

/// <summary>
/// Extends Sales Shipment Header with warding fields so that magical-cargo
/// shipments confirmed from BranArcaneScrollProcessing can be flagged for
/// warding and linked back to the warding order raised in Delyra's extension.
/// </summary>
tableextension 51004 ShipmentHeaderWardingExt extends "Sales Shipment Header"
{
    fields
    {
        field(51010; PTEWardingRequired; Boolean)
        {
            Caption = 'Warding Required';
            ToolTip = 'Specifies whether this shipment contains magical or hazardous cargo that requires warding by Delyra''s Enchantment Refresh Services before departure.';
            DataClassification = CustomerContent;
        }
        field(51011; PTECargoClassification; Text[50])
        {
            Caption = 'Cargo Classification';
            ToolTip = 'Specifies the magical or hazardous cargo classification that triggered the warding requirement (e.g. Volatile Arcane, Cursed Artefact, Unstable Reagent).';
            DataClassification = CustomerContent;
        }
        field(51012; PTEWardingOrderNo; Code[20])
        {
            Caption = 'Warding Order No.';
            ToolTip = 'Specifies the inbound service request number raised in Delyra''s Enchantment Refresh Services to perform the cargo warding.';
            DataClassification = CustomerContent;
        }
        field(51013; PTEWardingRequestedDate; Date)
        {
            Caption = 'Warding Requested Date';
            ToolTip = 'Specifies the date by which cargo warding must be completed before shipment departure.';
            DataClassification = CustomerContent;
        }
    }
}
