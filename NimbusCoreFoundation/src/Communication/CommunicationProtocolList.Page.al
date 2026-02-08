namespace Nubimancy.CoreFoundation.Communication;

page 80052 CommunicationProtocolList
{
    ApplicationArea = All;
    Caption = 'Communication Protocols';
    CardPageId = CommunicationProtocolCard;
    PageType = List;
    AboutTitle = 'About Communication Protocols';
    AboutText = 'Manage communication protocols and channels. Define protocol types, configure reliability settings, set distance ranges, and track costs per message. Active protocols are available for cross-realm communications.';
    SourceTable = CommunicationProtocol;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code identifying this communication protocol.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of this communication protocol.';
                }
                field(ProtocolType; Rec.ProtocolType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of communication channel.';
                }
                field("MaxDistance(km)"; Rec."MaxDistance(km)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum effective range of this protocol.';
                }
                field(ReliabilityPct; Rec.ReliabilityPct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reliability percentage of message delivery.';
                }
                field(CostPerMessage; Rec.CostPerMessage)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost per message sent using this protocol.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this protocol is currently operational.';
                }
            }
        }
    }
}
