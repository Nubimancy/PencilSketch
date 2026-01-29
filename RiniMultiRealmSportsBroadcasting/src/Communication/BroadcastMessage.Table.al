namespace Nubimancy.SportsBroadcasting.Communication;

using Nubimancy.Core.Geography;

table 55000 "Broadcast Message"
{
    Caption = 'Broadcast Message';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Message No."; Code[20])
        {
            Caption = 'Message No.';
            ToolTip = 'Specifies the unique identifier for this broadcast message.';
            ApplicationArea = All;
        }
        field(10; "Message Type"; Enum "Broadcast Message Type")
        {
            Caption = 'Message Type';
            ToolTip = 'Specifies the type of broadcast message (match result, ranking update, schedule change, etc.).';
            ApplicationArea = All;
        }
        field(11; Subject; Text[250])
        {
            Caption = 'Subject';
            ToolTip = 'Specifies the subject line of the broadcast message.';
            ApplicationArea = All;
        }
        field(12; Content; Blob)
        {
            Caption = 'Content';
            ToolTip = 'Specifies the full content of the broadcast message.';
            ApplicationArea = All;
        }
        field(13; Priority; Enum "Broadcast Priority")
        {
            Caption = 'Priority';
            ToolTip = 'Specifies the delivery priority for this broadcast message.';
            ApplicationArea = All;
        }
        field(20; "Source Arena Code"; Code[20])
        {
            Caption = 'Source Arena Code';
            ToolTip = 'Specifies the arena where the broadcast originated.';
            ApplicationArea = All;
            TableRelation = City."City Code";
        }
        field(21; "Source Event No."; Code[20])
        {
            Caption = 'Source Event No.';
            ToolTip = 'Specifies the event that triggered this broadcast message.';
            ApplicationArea = All;
        }
        field(22; "Related Tournament Code"; Code[20])
        {
            Caption = 'Related Tournament Code';
            ToolTip = 'Specifies the tournament related to this broadcast.';
            ApplicationArea = All;
        }
        field(30; "Distribution Channel"; Enum "Broadcast Channel")
        {
            Caption = 'Distribution Channel';
            ToolTip = 'Specifies the primary distribution channel (scroll network, magical communication, tavern announcements).';
            ApplicationArea = All;
        }
        field(31; "Total Recipients"; Integer)
        {
            Caption = 'Total Recipients';
            ToolTip = 'Specifies the total number of recipients for this broadcast.';
            ApplicationArea = All;
            Editable = false;
        }
        field(32; "Delivered Count"; Integer)
        {
            Caption = 'Delivered Count';
            ToolTip = 'Specifies the number of successfully delivered messages.';
            ApplicationArea = All;
            Editable = false;
        }
        field(33; "In Transit Count"; Integer)
        {
            Caption = 'In Transit Count';
            ToolTip = 'Specifies the number of messages currently in transit.';
            ApplicationArea = All;
            Editable = false;
        }
        field(34; "Failed Count"; Integer)
        {
            Caption = 'Failed Count';
            ToolTip = 'Specifies the number of messages that failed delivery.';
            ApplicationArea = All;
            Editable = false;
        }
        field(40; Status; Enum "Broadcast Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this broadcast message.';
            ApplicationArea = All;
        }
        field(41; "Created Date Time"; DateTime)
        {
            Caption = 'Created Date Time';
            ToolTip = 'Specifies when this broadcast message was created.';
            ApplicationArea = All;
            Editable = false;
        }
        field(42; "Sent Date Time"; DateTime)
        {
            Caption = 'Sent Date Time';
            ToolTip = 'Specifies when this broadcast message was sent.';
            ApplicationArea = All;
            Editable = false;
        }
        field(43; "Created By"; Code[50])
        {
            Caption = 'Created By';
            ToolTip = 'Specifies the user who created this broadcast message.';
            ApplicationArea = All;
            Editable = false;
        }
        field(50; "Auto-Generated"; Boolean)
        {
            Caption = 'Auto-Generated';
            ToolTip = 'Specifies whether this message was automatically generated from an event.';
            ApplicationArea = All;
        }
        field(51; "Include Tavern Network"; Boolean)
        {
            Caption = 'Include Tavern Network';
            ToolTip = 'Specifies whether to distribute this message to the tavern network.';
            ApplicationArea = All;
        }
    }

    keys
    {
        key(PK; "Message No.")
        {
            Clustered = true;
        }
        key(StatusKey; Status, "Created Date Time")
        {
        }
        key(TournamentKey; "Related Tournament Code", "Created Date Time")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Message No.", Subject, "Message Type", Status)
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date Time" := CurrentDateTime();
        "Created By" := CopyStr(UserId(), 1, MaxStrLen("Created By"));
        Status := Status::Draft;
    end;

    procedure GetContent() MessageContent: Text
    var
        InStream: InStream;
    begin
        CalcFields(Content);
        Content.CreateInStream(InStream, TextEncoding::UTF8);
        InStream.ReadText(MessageContent);
    end;

    procedure SetContent(MessageContent: Text)
    var
        OutStream: OutStream;
    begin
        Clear(Content);
        Content.CreateOutStream(OutStream, TextEncoding::UTF8);
        OutStream.WriteText(MessageContent);
        Modify();
    end;
}
