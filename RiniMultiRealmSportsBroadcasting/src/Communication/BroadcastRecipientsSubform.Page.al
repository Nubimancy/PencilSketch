namespace Nubimancy.SportsBroadcasting.Communication;

page 55001 "Broadcast Recipients Subform"
{
    Caption = 'Recipients';
    PageType = ListPart;
    SourceTable = "Broadcast Recipient";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(RecipientsGroup)
            {
                field("Recipient Type"; Rec."Recipient Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of recipient.';
                }
                field("Recipient Code"; Rec."Recipient Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the code identifying the recipient.';
                }
                field("Recipient Name"; Rec."Recipient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the recipient.';
                }
                field("Channel Used"; Rec."Channel Used")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the communication channel used for delivery.';
                }
                field("Delivery Status"; Rec."Delivery Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery status for this recipient.';
                }
                field("Delivery Date Time"; Rec."Delivery Date Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the message was delivered to this recipient.';
                }
                field("Failure Reason"; Rec."Failure Reason")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reason if delivery failed.';
                }
            }
        }
    }
}
