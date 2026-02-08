namespace Nubimancy.SportsBroadcasting.Communication;

using Nubimancy.Core.Geography;

table 55001 BroadcastRecipient
{
    Caption = 'Broadcast Recipient';
    DataClassification = CustomerContent;

    fields
    {
        field(1; MessageNo.; Code[20])
        {
            Caption = 'Message No.';
            ToolTip = 'Specifies the broadcast message number.';
            ApplicationArea = All;
            TableRelation = "Broadcast Message"."Message No.";
        }
        field(2; LineNo.; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line number for this recipient.';
            ApplicationArea = All;
        }
        field(10; RecipientType; Enum "Broadcast Recipient Type")
        {
            Caption = 'Recipient Type';
            ToolTip = 'Specifies the type of recipient (city, tavern hub, specific contact).';
            ApplicationArea = All;
        }
        field(11; RecipientCode; Code[20])
        {
            Caption = 'Recipient Code';
            ToolTip = 'Specifies the code identifying the recipient.';
            ApplicationArea = All;
            TableRelation = if ("Recipient Type" = const(City)) City."City Code";
        }
        field(12; RecipientName; Text[100])
        {
            Caption = 'Recipient Name';
            ToolTip = 'Specifies the name of the recipient.';
            ApplicationArea = All;
        }
        field(20; DeliveryStatus; Enum "Delivery Status")
        {
            Caption = 'Delivery Status';
            ToolTip = 'Specifies the delivery status for this recipient.';
            ApplicationArea = All;
        }
        field(21; DeliveryDateTime; DateTime)
        {
            Caption = 'Delivery Date Time';
            ToolTip = 'Specifies when the message was delivered to this recipient.';
            ApplicationArea = All;
        }
        field(22; FailureReason; Text[250])
        {
            Caption = 'Failure Reason';
            ToolTip = 'Specifies the reason if delivery failed.';
            ApplicationArea = All;
        }
        field(30; ChannelUsed; Enum "Broadcast Channel")
        {
            Caption = 'Channel Used';
            ToolTip = 'Specifies the communication channel used for delivery.';
            ApplicationArea = All;
        }
        field(31; InteractionLogEntryNo.; Integer)
        {
            Caption = 'Interaction Log Entry No.';
            ToolTip = 'Specifies the interaction log entry number for tracking.';
            ApplicationArea = All;
        }
    }

    keys
    {
        key(PK; "Message No.", "Line No.")
        {
            Clustered = true;
        }
        key(StatusKey; "Delivery Status", "Message No.")
        {
        }
    }
}
