namespace Nubimancy.CoreFoundation.Communication;

page 80053 CommunicationProtocolCard
{
    ApplicationArea = All;
    Caption = 'Communication Protocol Card';
    PageType = Card;
    AboutTitle = 'About Communication Protocol';
    AboutText = 'Configure a communication protocol. Set the protocol type, define operational parameters like maximum distance and reliability, track costs, and control whether the protocol is active for use in communications.';
    SourceTable = CommunicationProtocol;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
            }

            group(Settings)
            {
                Caption = 'Settings';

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
            }

            group(Status)
            {
                Caption = 'Status';

                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this protocol is currently operational.';
                }
            }
        }
    }
}
