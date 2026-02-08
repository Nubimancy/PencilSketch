namespace Nubimancy.CommunityEvent.Event;

using Nubimancy.CommunityEvent.Event;

table 64021 EventSupplyDelivery
{
    Caption = 'Event Supply Delivery';
    DataClassification = CustomerContent;

    fields
    {
        field(1; DeliveryNo; Code[20])
        {
            Caption = 'Delivery No.';
            ToolTip = 'Specifies the unique identifier for this delivery.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; ContractNo; Code[20])
        {
            Caption = 'Contract No.';
            ToolTip = 'Specifies the contract this delivery is for.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = EventSupplyContract.ContractNo;
        }
        field(3; LineNo; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; ItemNo; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item number (ale type).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(11; ItemDescription; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the description of the item.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; QuantityContracted; Integer)
        {
            Caption = 'Quantity Contracted';
            ToolTip = 'Specifies the contracted quantity in barrels.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; QuantityDelivered; Integer)
        {
            Caption = 'Quantity Delivered';
            ToolTip = 'Specifies the actual quantity delivered.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(22; QuantityReturned; Integer)
        {
            Caption = 'Quantity Returned';
            ToolTip = 'Specifies the quantity returned after the event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(23; QuantityConsumed; Integer)
        {
            Caption = 'Quantity Consumed';
            ToolTip = 'Specifies the calculated consumed quantity.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; DeliveryDate; Date)
        {
            Caption = 'Delivery Date';
            ToolTip = 'Specifies the scheduled delivery date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; ActualDeliveryDate; Date)
        {
            Caption = 'Actual Delivery Date';
            ToolTip = 'Specifies the actual delivery date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(32; DeliveryStatus; Option)
        {
            Caption = 'Delivery Status';
            ToolTip = 'Specifies the status of the delivery.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Planned","In Transit","Delivered","Returned";
            OptionCaption = ' ,Planned,In Transit,Delivered,Returned';
        }
        field(40; UnitPrice; Decimal)
        {
            Caption = 'Unit Price';
            ToolTip = 'Specifies the unit price per barrel.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(41; LineAmount; Decimal)
        {
            Caption = 'Line Amount';
            ToolTip = 'Specifies the total line amount.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(50; QualityVerified; Boolean)
        {
            Caption = 'Quality Verified';
            ToolTip = 'Specifies if quality was verified at delivery.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(51; QualityNotes; Text[250])
        {
            Caption = 'Quality Notes';
            ToolTip = 'Specifies quality verification notes.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; DeliveryNo, LineNo)
        {
            Clustered = true;
        }
        key(Contract; ContractNo)
        {
            SumIndexFields = "Quantity Contracted", "Quantity Delivered", "Quantity Returned", "Quantity Consumed", "Line Amount";
        }
    }
}
