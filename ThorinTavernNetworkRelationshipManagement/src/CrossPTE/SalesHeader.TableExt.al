namespace Nubimancy.TavernNetwork.CrossPTE;

tableextension 63004 "Sales Header Tavern Ext" extends "Sales Header"
{
    fields
    {
        field(63000; "Tavern Delivery Context"; Text[100])
        {
            Caption = 'Tavern Delivery Context';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the delivery context for this tavern order (scheduled, urgent, event supply).';
        }
        field(63001; "Courier Resource No."; Code[20])
        {
            Caption = 'Courier Resource No.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the Alebound Courier assigned to deliver this order.';
        }
        field(63002; "Hub Location Code"; Code[10])
        {
            Caption = 'Hub Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the distribution hub this order ships from.';
        }
        field(63003; "Event Reference No."; Code[20])
        {
            Caption = 'Event Reference No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the event reference number if this is an event supply order.';
        }
    }
}
