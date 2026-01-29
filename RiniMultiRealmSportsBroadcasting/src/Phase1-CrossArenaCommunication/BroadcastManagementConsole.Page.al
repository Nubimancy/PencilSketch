namespace Nubimancy.SportsBroadcasting.Communication;

using Nubimancy.SportsBroadcasting.Enums;

page 55200 "Broadcast Management Console"
{
    Caption = 'Broadcast Management Console';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Broadcast Message";
    CardPageId = "Broadcast Management Console";
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(Messages)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number for this broadcast message.';
                }
                field("Message Subject"; Rec."Message Subject")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the subject of the broadcast message.';
                }
                field("Message Status"; Rec."Message Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current delivery status of the broadcast message.';
                }
                field("Broadcast Channel"; Rec."Broadcast Channel")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the communication channel used for this broadcast.';
                }
                field("Source City Code"; Rec."Source City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city from which the broadcast originates.';
                }
                field("Destination City Code"; Rec."Destination City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target city for this broadcast message.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event associated with this broadcast message.';
                }
                field("Is Emergency"; Rec."Is Emergency")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is an emergency broadcast.';
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority level of the broadcast.';
                }
                field("Created Date-Time"; Rec."Created Date-Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the broadcast message was created.';
                }
                field("Sent Date-Time"; Rec."Sent Date-Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the broadcast message was sent.';
                }
                field("Delivered Date-Time"; Rec."Delivered Date-Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the broadcast message was delivered.';
                }
                field("Failure Reason"; Rec."Failure Reason")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reason the broadcast delivery failed.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(DistributeAll)
            {
                Caption = 'Distribute to All Cities';
                ToolTip = 'Distributes the selected broadcast message to all arena cities.';
                ApplicationArea = All;
                Image = SendMail;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    BroadcastEngine: Codeunit "Broadcast Distribution Engine";
                begin
                    BroadcastEngine.DistributeMessage(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(EmergencyBroadcast)
            {
                Caption = 'Emergency Broadcast';
                ToolTip = 'Creates and distributes an emergency broadcast to all cities immediately.';
                ApplicationArea = All;
                Image = Warning;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    BroadcastEngine: Codeunit "Broadcast Distribution Engine";
                begin
                    BroadcastEngine.CreateEmergencyBroadcast(Rec."Event No.", Rec."Source City Code", Rec."Message Body");
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
