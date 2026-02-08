namespace Nubimancy.Supply.Logistics;

table 81021 ShipmentLine
{
    Caption = 'Shipment Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ShipmentNo.; Code[20])
        {
            Caption = 'Shipment No.';
            ToolTip = 'Specifies the shipment number that this line belongs to.';
            DataClassification = CustomerContent;
            TableRelation = "Shipment Header"."No.";
        }
        field(2; LineNo.; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line number for this shipment line.';
            DataClassification = CustomerContent;
        }
        field(10; ItemNo.; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item number being shipped on this line.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";

            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if Item.Get("Item No.") then
                    Description := Item.Description;
            end;
        }
        field(11; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the item being shipped.';
            DataClassification = CustomerContent;
        }
        field(20; Quantity; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity of the item being shipped.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(21; UnitofMeasureCode; Code[10])
        {
            Caption = 'Unit of Measure Code';
            ToolTip = 'Specifies the unit of measure for the item being shipped.';
            DataClassification = CustomerContent;
            TableRelation = "Unit of Measure".Code;
        }
        field(30; Weight; Decimal)
        {
            Caption = 'Weight';
            ToolTip = 'Specifies the weight of this shipment line.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(31; LineCost; Decimal)
        {
            Caption = 'Line Cost';
            ToolTip = 'Specifies the cost for this shipment line.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            AutoFormatType = 1;
        }
    }

    keys
    {
        key(PK; "Shipment No.", "Line No.")
        {
            Clustered = true;
        }
        key(Item; "Item No.")
        {
        }
        key(ByShipment; "Shipment No.")
        {
            SumIndexFields = "Quantity", "Weight", "Line Cost";
        }
    }
}
