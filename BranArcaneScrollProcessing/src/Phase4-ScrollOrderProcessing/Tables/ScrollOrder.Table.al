namespace Nubimancy.ArcaneScroll.ScrollOrder;

table 51006 "Scroll Order"
{
    Caption = 'Scroll Order';
    DataClassification = CustomerContent;
    LookupPageId = "Scroll Order Processing";
    DrillDownPageId = "Scroll Order Processing";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry number for this scroll order.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Scroll Received Date"; Date)
        {
            Caption = 'Scroll Received Date';
            ToolTip = 'Specifies the date the scroll was received.';
            DataClassification = CustomerContent;
        }
        field(3; "Scroll Received Time"; Time)
        {
            Caption = 'Scroll Received Time';
            ToolTip = 'Specifies the time the scroll was received.';
            DataClassification = CustomerContent;
        }
        field(4; "Sender Code"; Code[20])
        {
            Caption = 'Sender Code';
            ToolTip = 'Specifies the scroll sender code.';
            DataClassification = CustomerContent;
            TableRelation = "Scroll Sender".Code;
        }
        field(5; "Sender Signature"; Text[250])
        {
            Caption = 'Sender Signature';
            ToolTip = 'Specifies the sender signature found on the scroll for authentication.';
            DataClassification = CustomerContent;
        }
        field(6; "Auth. Status"; Enum "Scroll Auth. Status")
        {
            Caption = 'Authentication Status';
            ToolTip = 'Specifies the authentication status of this scroll order.';
            DataClassification = CustomerContent;
        }
        field(7; "Order Status"; Enum "Scroll Order Status")
        {
            Caption = 'Order Status';
            ToolTip = 'Specifies the processing status of this scroll order.';
            DataClassification = CustomerContent;
        }
        field(8; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item requested in the scroll order.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(9; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the description of the item requested.';
            DataClassification = CustomerContent;
        }
        field(10; "Requested Quantity"; Decimal)
        {
            Caption = 'Requested Quantity';
            ToolTip = 'Specifies the quantity requested in the scroll order.';
            DataClassification = CustomerContent;
        }
        field(11; "Available Quantity"; Decimal)
        {
            Caption = 'Available Quantity';
            ToolTip = 'Specifies the currently available quantity for fulfillment.';
            DataClassification = CustomerContent;
        }
        field(12; "Scroll Content"; Text[2048])
        {
            Caption = 'Scroll Content';
            ToolTip = 'Specifies the raw content of the received scroll.';
            DataClassification = CustomerContent;
        }
        field(13; "Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
            ToolTip = 'Specifies the sales order created from this scroll order.';
            DataClassification = CustomerContent;
        }
        field(14; "Response Sent"; Boolean)
        {
            Caption = 'Response Sent';
            ToolTip = 'Specifies whether a response scroll has been sent back to the sender.';
            DataClassification = CustomerContent;
        }
        field(15; "Response Content"; Text[2048])
        {
            Caption = 'Response Content';
            ToolTip = 'Specifies the content of the response scroll sent to the sender.';
            DataClassification = CustomerContent;
        }
        field(16; "Processed By"; Code[50])
        {
            Caption = 'Processed By';
            ToolTip = 'Specifies the user who processed this scroll order.';
            DataClassification = CustomerContent;
        }
        field(17; "Processed Date"; Date)
        {
            Caption = 'Processed Date';
            ToolTip = 'Specifies the date this scroll order was processed.';
            DataClassification = CustomerContent;
        }
        field(18; "Source Realm"; Text[100])
        {
            Caption = 'Source Realm';
            ToolTip = 'Specifies the realm the scroll was sent from.';
            DataClassification = CustomerContent;
        }
        field(19; "Priority"; Option)
        {
            Caption = 'Priority';
            ToolTip = 'Specifies the priority of this scroll order.';
            DataClassification = CustomerContent;
            OptionMembers = " ",Low,Normal,High,Urgent;
            OptionCaption = ' ,Low,Normal,High,Urgent';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Status; "Order Status") { }
        key(SenderDate; "Sender Code", "Scroll Received Date") { }
        key(Priority; Priority, "Order Status") { }
    }
}
