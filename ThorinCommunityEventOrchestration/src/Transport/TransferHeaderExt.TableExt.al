namespace Nubimancy.CommunityEvent.Transport;

using Microsoft.Inventory.Transfer;
using Nubimancy.CommunityEvent.Transport;
using Nubimancy.CommunityEvent.Collaboration;

tableextension 64000 TransferHeaderExt extends "Transfer Header"
{
    fields
    {
        field(64000; "Multi-Modal Route No."; Code[20])
        {
            Caption = 'Multi-Modal Route No.';
            ToolTip = 'Specifies the multi-modal route plan for this transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Multi-Modal Route Plan"."Route No.";
        }
        field(64001; "Shared Convoy No."; Code[20])
        {
            Caption = 'Shared Convoy No.';
            ToolTip = 'Specifies the shared convoy schedule for this transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Shared Convoy Schedule"."Convoy No.";
        }
        field(64002; "Preservation Requirement %"; Decimal)
        {
            Caption = 'Preservation Requirement %';
            ToolTip = 'Specifies the minimum preservation effectiveness required at destination.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(64003; "Backup Route No."; Code[20])
        {
            Caption = 'Backup Route No.';
            ToolTip = 'Specifies the backup route to use if the primary route fails.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Multi-Modal Route Plan"."Route No.";
        }
    }
}
