namespace Nubimancy.SportsBroadcasting.Integration;

using Nubimancy.Exhibition.Events;
using Nubimancy.SportsBroadcasting.Communication;
using Nubimancy.SportsBroadcasting.Promotion;

tableextension 55040 "Event Header Ext" extends "Event Header"
{
    fields
    {
        field(55040; "Broadcast Distribution List"; Text[250])
        {
            Caption = 'Broadcast Distribution List';
            ToolTip = 'Specifies the distribution list for broadcast messages related to this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55041; "Promotional Campaign No."; Code[20])
        {
            Caption = 'Promotional Campaign No.';
            ToolTip = 'Specifies the promotional campaign linked to this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Promotional Campaign"."Campaign No.";
        }
        field(55042; "Auto-Broadcast Results"; Boolean)
        {
            Caption = 'Auto-Broadcast Results';
            ToolTip = 'Specifies whether to automatically broadcast results when this event completes.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55043; "Broadcast Priority"; Enum "Broadcast Priority")
        {
            Caption = 'Broadcast Priority';
            ToolTip = 'Specifies the priority for broadcast messages from this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55044; "Last Broadcast Message No."; Code[20])
        {
            Caption = 'Last Broadcast Message No.';
            ToolTip = 'Specifies the last broadcast message sent for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Broadcast Message"."Message No.";
            Editable = false;
        }
        field(55045; "Include in Tavern Network"; Boolean)
        {
            Caption = 'Include in Tavern Network';
            ToolTip = 'Specifies whether to include this event in tavern network broadcasts.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55046; "Expected Fan Engagement"; Decimal)
        {
            Caption = 'Expected Fan Engagement';
            ToolTip = 'Specifies the expected fan engagement percentage for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
