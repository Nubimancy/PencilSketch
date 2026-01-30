namespace Nubimancy.CommunityEvent.Transport;

using Microsoft.Inventory.Transfer;
using Nubimancy.CommunityEvent.Transport;

tableextension 64001 ShippingAgentExt extends "Shipping Agent"
{
    fields
    {
        field(64000; "Transport Mode Code"; Code[20])
        {
            Caption = 'Transport Mode Code';
            ToolTip = 'Specifies the transport mode classification for this shipping agent.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = TransportMode.Code;
        }
        field(64001; "Preservation Capability %"; Integer)
        {
            Caption = 'Preservation Capability %';
            ToolTip = 'Specifies the preservation effectiveness rating for this shipping agent (0-100).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        field(64002; "Climate Control Available"; Boolean)
        {
            Caption = 'Climate Control Available';
            ToolTip = 'Specifies if this shipping agent has climate control capability.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(64003; "Weather Dependent"; Boolean)
        {
            Caption = 'Weather Dependent';
            ToolTip = 'Specifies if this shipping agent is affected by weather conditions.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
