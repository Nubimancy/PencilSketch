namespace Nimbus.CoreFoundation.Communication.Messages;

/// <summary>
/// List page for Scroll Messages
/// </summary>
page 80021 ScrollMessageList
{
    Caption = 'Scroll Messages';
    PageType = List;
    SourceTable = ScrollMessage;
    CardPageId = ScrollMessageCard;
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(MessageNo; Rec.MessageNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the message number.';
                }
                field(Subject; Rec.Subject)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the message subject.';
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
            }
        }
    }
}
