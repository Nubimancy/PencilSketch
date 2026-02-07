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
                }
                field("Recipient Name"; Rec."Recipient Name")
                {
                    ApplicationArea = All;
                }
                field("Channel Used"; Rec."Channel Used")
                {
                    ApplicationArea = All;
                }
                field("Delivery Status"; Rec."Delivery Status")
                {
                    ApplicationArea = All;
                }
                field("Delivery Date Time"; Rec."Delivery Date Time")
                {
                    ApplicationArea = All;
                }
                field("Failure Reason"; Rec."Failure Reason")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
