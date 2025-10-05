namespace Nimbus.CoreFoundation.Communication.Protocols;

/// <summary>
/// List page for Communication Protocols
/// </summary>
page 80020 CommunicationProtocolList
{
    Caption = 'Communication Protocols';
    PageType = List;
    SourceTable = CommunicationProtocol;
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the protocol code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the protocol description.';
                }
                field(MessageType; Rec.MessageType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the message type for this protocol.';
                }
                field(DefaultPriority; Rec.DefaultPriority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default priority level.';
                }
                field(RequiresEncryption; Rec.RequiresEncryption)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether messages using this protocol require encryption.';
                }
                field(RequiresAcknowledgment; Rec.RequiresAcknowledgment)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether messages require acknowledgment.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this protocol is blocked.';
                }
            }
        }
    }
}
