namespace Nubimancy.SportsBroadcasting.Communication;

using Nubimancy.SportsBroadcasting.Enums;
using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.Exhibition.Event;

table 55000 "Broadcast Message"
{
    Caption = 'Broadcast Message';
    DataClassification = CustomerContent;
    LookupPageId = "Broadcast Management Console";
    DrillDownPageId = "Broadcast Management Console";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this broadcast message.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Message Subject"; Text[100])
        {
            Caption = 'Message Subject';
            ToolTip = 'Specifies the subject of the broadcast message.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Message Body"; Text[2048])
        {
            Caption = 'Message Body';
            ToolTip = 'Specifies the full content of the broadcast message.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "Message Status"; Enum "Broadcast Message Status")
        {
            Caption = 'Message Status';
            ToolTip = 'Specifies the current delivery status of the broadcast message.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; "Broadcast Channel"; Enum "Broadcast Channel")
        {
            Caption = 'Broadcast Channel';
            ToolTip = 'Specifies the communication channel used for this broadcast.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Source City Code"; Code[20])
        {
            Caption = 'Source City Code';
            ToolTip = 'Specifies the city from which the broadcast originates.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(11; "Destination City Code"; Code[20])
        {
            Caption = 'Destination City Code';
            ToolTip = 'Specifies the target city for this broadcast message.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(12; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event associated with this broadcast message.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(20; "Created Date-Time"; DateTime)
        {
            Caption = 'Created Date-Time';
            ToolTip = 'Specifies when the broadcast message was created.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Sent Date-Time"; DateTime)
        {
            Caption = 'Sent Date-Time';
            ToolTip = 'Specifies when the broadcast message was sent.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(22; "Delivered Date-Time"; DateTime)
        {
            Caption = 'Delivered Date-Time';
            ToolTip = 'Specifies when the broadcast message was delivered.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; "Is Emergency"; Boolean)
        {
            Caption = 'Is Emergency';
            ToolTip = 'Specifies whether this is an emergency broadcast requiring immediate distribution.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; Priority; Integer)
        {
            Caption = 'Priority';
            ToolTip = 'Specifies the priority level of the broadcast (1 = highest).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 1;
            MaxValue = 10;
            InitValue = 5;
        }
        field(40; "Failure Reason"; Text[250])
        {
            Caption = 'Failure Reason';
            ToolTip = 'Specifies the reason the broadcast delivery failed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(41; "Retry Count"; Integer)
        {
            Caption = 'Retry Count';
            ToolTip = 'Specifies the number of delivery retry attempts.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(50; "Protocol Code"; Code[20])
        {
            Caption = 'Protocol Code';
            ToolTip = 'Specifies the communication protocol used for delivery.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(StatusKey; "Message Status", "Created Date-Time")
        {
        }
        key(EventKey; "Event No.", "Message Status")
        {
        }
        key(DestinationKey; "Destination City Code", "Message Status")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Message Subject", "Message Status")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date-Time" := CurrentDateTime();
    end;
}
