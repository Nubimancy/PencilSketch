namespace Nubimancy.CommunityEvent.Event;

using Microsoft.Sales.Document;
using Nubimancy.CommunityEvent.Event;

tableextension 64003 SalesHeaderExt extends "Sales Header"
{
    fields
    {
        field(64000; PTEEventSupplyContractNo.; Code[20])
        {
            Caption = 'Event Supply Contract No.';
            ToolTip = 'Specifies the event supply contract reference for this order.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Event Supply Contract"."Contract No.";
        }
        field(64001; PTEEventName; Text[100])
        {
            Caption = 'Event Name';
            ToolTip = 'Specifies the event name.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(64002; PTEEventDate; Date)
        {
            Caption = 'Event Date';
            ToolTip = 'Specifies the event date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
