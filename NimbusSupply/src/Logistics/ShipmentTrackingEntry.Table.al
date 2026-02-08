namespace Nubimancy.Supply.Logistics;

table 81022 ShipmentTrackingEntry
{
    Caption = 'Shipment Tracking Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this tracking record.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; ShipmentNo.; Code[20])
        {
            Caption = 'Shipment No.';
            ToolTip = 'Specifies the shipment number that this tracking entry is associated with.';
            DataClassification = CustomerContent;
            TableRelation = "Shipment Header"."No.";
        }
        field(10; TrackingDate; DateTime)
        {
            Caption = 'Tracking Date';
            ToolTip = 'Specifies the date and time when this tracking entry was recorded.';
            DataClassification = CustomerContent;
        }
        field(11; LocationCode; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location where this tracking update was recorded.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(20; StatusUpdate; Text[250])
        {
            Caption = 'Status Update';
            ToolTip = 'Specifies the status update message for this tracking entry.';
            DataClassification = CustomerContent;
        }
        field(21; ShipmentStatus; Enum "Shipment Status")
        {
            Caption = 'Shipment Status';
            ToolTip = 'Specifies the shipment status at the time of this tracking entry.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Shipment; "Shipment No.", "Tracking Date")
        {
        }
    }
}
