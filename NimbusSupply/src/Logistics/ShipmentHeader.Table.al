namespace Nubimancy.Supply.Logistics;

using Nubimancy.Supply.Route;

table 81020 ShipmentHeader
{
    Caption = 'Shipment Header';
    DataClassification = CustomerContent;
    LookupPageId = "Shipment List";
    DrillDownPageId = "Shipment List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the unique identifier for the shipment.';
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the shipment.';
            DataClassification = CustomerContent;
        }
        field(10; ShipmentStatus; Enum "Shipment Status")
        {
            Caption = 'Shipment Status';
            ToolTip = 'Specifies the current status of the shipment.';
            DataClassification = CustomerContent;
        }
        field(20; RouteCode; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the route code used for this shipment.';
            DataClassification = CustomerContent;
            TableRelation = "Route Header".Code;
        }
        field(21; OriginLocationCode; Code[10])
        {
            Caption = 'Origin Location Code';
            ToolTip = 'Specifies the location code where the shipment originates.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(22; DestinationLocationCode; Code[10])
        {
            Caption = 'Destination Location Code';
            ToolTip = 'Specifies the location code where the shipment is destined.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(30; ShippingAgentCode; Code[10])
        {
            Caption = 'Shipping Agent Code';
            ToolTip = 'Specifies the shipping agent responsible for this shipment.';
            DataClassification = CustomerContent;
            TableRelation = "Shipping Agent".Code;
        }
        field(40; PlannedShipmentDate; Date)
        {
            Caption = 'Planned Shipment Date';
            ToolTip = 'Specifies the planned date when the shipment is scheduled to depart.';
            DataClassification = CustomerContent;
        }
        field(41; ActualShipmentDate; Date)
        {
            Caption = 'Actual Shipment Date';
            ToolTip = 'Specifies the actual date when the shipment departed.';
            DataClassification = CustomerContent;
        }
        field(42; ExpectedDeliveryDate; Date)
        {
            Caption = 'Expected Delivery Date';
            ToolTip = 'Specifies the expected date when the shipment will be delivered.';
            DataClassification = CustomerContent;
        }
        field(43; ActualDeliveryDate; Date)
        {
            Caption = 'Actual Delivery Date';
            ToolTip = 'Specifies the actual date when the shipment was delivered.';
            DataClassification = CustomerContent;
        }
        field(50; TotalWeight; Decimal)
        {
            Caption = 'Total Weight';
            ToolTip = 'Specifies the total weight of the shipment.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(51; TotalCost; Decimal)
        {
            Caption = 'Total Cost';
            ToolTip = 'Specifies the total cost of the shipment.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            AutoFormatType = 1;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(Status; "Shipment Status")
        {
        }
        key(Route; "Route Code")
        {
        }
    }
}
