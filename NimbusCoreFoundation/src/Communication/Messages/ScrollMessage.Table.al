namespace Nimbus.CoreFoundation.Communication.Messages;

using Nimbus.CoreFoundation.Communication.Protocols;
using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Scroll Message - magical communication messages between businesses/cities
/// </summary>
table 80021 ScrollMessage
{
    Caption = 'Scroll Message';
    DataClassification = CustomerContent;

    fields
    {
        field(1; MessageNo; Code[20])
        {
            Caption = 'Message No.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(10; ProtocolCode; Code[20])
        {
            Caption = 'Protocol Code';
            DataClassification = CustomerContent;
            TableRelation = CommunicationProtocol;
        }
        field(11; MessageType; Enum MessageType)
        {
            Caption = 'Message Type';
            DataClassification = CustomerContent;
        }
        field(12; Priority; Enum MessagePriority)
        {
            Caption = 'Priority';
            DataClassification = CustomerContent;
        }
        field(20; SenderName; Text[100])
        {
            Caption = 'Sender Name';
            DataClassification = CustomerContent;
        }
        field(21; SenderCityCode; Code[20])
        {
            Caption = 'Sender City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(22; SenderBusinessName; Text[100])
        {
            Caption = 'Sender Business Name';
            DataClassification = CustomerContent;
        }
        field(30; RecipientName; Text[100])
        {
            Caption = 'Recipient Name';
            DataClassification = CustomerContent;
        }
        field(31; RecipientCityCode; Code[20])
        {
            Caption = 'Recipient City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(32; RecipientBusinessName; Text[100])
        {
            Caption = 'Recipient Business Name';
            DataClassification = CustomerContent;
        }
        field(40; Subject; Text[250])
        {
            Caption = 'Subject';
            DataClassification = CustomerContent;
        }
        field(41; MessageBody; Blob)
        {
            Caption = 'Message Body';
            DataClassification = CustomerContent;
        }
        field(50; SentDateTime; DateTime)
        {
            Caption = 'Sent Date Time';
            DataClassification = CustomerContent;
        }
        field(51; DeliveredDateTime; DateTime)
        {
            Caption = 'Delivered Date Time';
            DataClassification = CustomerContent;
        }
        field(52; AcknowledgedDateTime; DateTime)
        {
            Caption = 'Acknowledged Date Time';
            DataClassification = CustomerContent;
        }
        field(60; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Draft,Sent,InTransit,Delivered,Acknowledged,Failed;
            OptionCaption = 'Draft,Sent,In Transit,Delivered,Acknowledged,Failed';
        }
        field(61; FailureReason; Text[250])
        {
            Caption = 'Failure Reason';
            DataClassification = CustomerContent;
        }
        field(70; RelatedDocumentType; Text[50])
        {
            Caption = 'Related Document Type';
            DataClassification = CustomerContent;
        }
        field(71; RelatedDocumentNo; Code[20])
        {
            Caption = 'Related Document No.';
            DataClassification = CustomerContent;
        }
        field(100; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; MessageNo)
        {
            Clustered = true;
        }
        key(Status; Status, SentDateTime)
        {
        }
        key(Sender; SenderCityCode, SenderBusinessName)
        {
        }
        key(Recipient; RecipientCityCode, RecipientBusinessName)
        {
        }
        key(RelatedDoc; RelatedDocumentType, RelatedDocumentNo)
        {
        }
    }

    trigger OnInsert()
    begin
        LastModifiedDateTime := CurrentDateTime();
        if Status = Status::Draft then
            Status := Status::Draft;
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;

    /// <summary>
    /// Sets the message body text
    /// </summary>
    procedure SetMessageBody(BodyText: Text)
    var
        OutStr: OutStream;
    begin
        Clear(MessageBody);
        MessageBody.CreateOutStream(OutStr);
        OutStr.WriteText(BodyText);
    end;

    /// <summary>
    /// Gets the message body text
    /// </summary>
    procedure GetMessageBody() BodyText: Text
    var
        InStr: InStream;
    begin
        CalcFields(MessageBody);
        MessageBody.CreateInStream(InStr);
        InStr.ReadText(BodyText);
    end;
}
