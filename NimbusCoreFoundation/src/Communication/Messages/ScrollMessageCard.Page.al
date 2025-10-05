namespace Nimbus.CoreFoundation.Communication.Messages;

/// <summary>
/// Card page for Scroll Message
/// </summary>
page 80022 ScrollMessageCard
{
    Caption = 'Scroll Message Card';
    PageType = Card;
    SourceTable = ScrollMessage;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field(MessageNo; Rec.MessageNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the message number.';
                }
                field(ProtocolCode; Rec.ProtocolCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the communication protocol.';
                }
                field(MessageType; Rec.MessageType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the message type.';
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the message priority.';
                }
            }
            group(Sender)
            {
                Caption = 'Sender';

                field(SenderName; Rec.SenderName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sender name.';
                }
                field(SenderCityCode; Rec.SenderCityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sender city.';
                }
                field(SenderBusinessName; Rec.SenderBusinessName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sender business name.';
                }
            }
            group(Recipient)
            {
                Caption = 'Recipient';

                field(RecipientName; Rec.RecipientName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the recipient name.';
                }
                field(RecipientCityCode; Rec.RecipientCityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the recipient city.';
                }
                field(RecipientBusinessName; Rec.RecipientBusinessName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the recipient business name.';
                }
            }
            group(Content)
            {
                Caption = 'Content';

                field(Subject; Rec.Subject)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the message subject.';
                }
            }
            group(Status_Group)
            {
                Caption = 'Status';

                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the message status.';
                }
                field(SentDateTime; Rec.SentDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the message was sent.';
                }
                field(DeliveredDateTime; Rec.DeliveredDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the message was delivered.';
                }
                field(AcknowledgedDateTime; Rec.AcknowledgedDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the message was acknowledged.';
                }
                field(FailureReason; Rec.FailureReason)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reason for failure if status is Failed.';
                }
            }
            group(RelatedDocument)
            {
                Caption = 'Related Document';

                field(RelatedDocumentType; Rec.RelatedDocumentType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the related document type.';
                }
                field(RelatedDocumentNo; Rec.RelatedDocumentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the related document number.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
}
