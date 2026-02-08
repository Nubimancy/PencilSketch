namespace Nubimancy.TavernNetwork.CrossPTE;

tableextension 63004 SalesHeaderTavernExt extends "Sales Header"
{
    fields
    {
        field(63000; PTETavernDeliveryContext; Text[100])
        {
            Caption = 'Tavern Delivery Context';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the delivery context for this tavern order (scheduled, urgent, event supply).';
        }
        field(63001; PTECourierResourceNo.; Code[20])
        {
            Caption = 'Courier Resource No.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the Alebound Courier assigned to deliver this order.';
        }
        field(63002; PTEHubLocationCode; Code[10])
        {
            Caption = 'Hub Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the distribution hub this order ships from.';
        }
        field(63003; PTEEventReferenceNo.; Code[20])
        {
            Caption = 'Event Reference No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the event reference number if this is an event supply order.';
        }
    }
}
