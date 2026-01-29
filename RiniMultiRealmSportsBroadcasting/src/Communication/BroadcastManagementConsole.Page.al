namespace Nubimancy.SportsBroadcasting.Communication;

page 55000 "Broadcast Management Console"
{
    Caption = 'Broadcast Management Console';
    PageType = Document;
    SourceTable = "Broadcast Message";
    ApplicationArea = All;
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Message No."; Rec."Message No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for this broadcast message.';
                }
                field("Message Type"; Rec."Message Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of broadcast message.';
                }
                field(Subject; Rec.Subject)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the subject line of the broadcast message.';
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery priority for this broadcast message.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of this broadcast message.';
                    Editable = false;
                }
            }
            group(Source)
            {
                Caption = 'Source Information';

                field("Source Arena Code"; Rec."Source Arena Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena where the broadcast originated.';
                }
                field("Source Event No."; Rec."Source Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event that triggered this broadcast message.';
                }
                field("Related Tournament Code"; Rec."Related Tournament Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the tournament related to this broadcast.';
                }
                field("Auto-Generated"; Rec."Auto-Generated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this message was automatically generated from an event.';
                    Editable = false;
                }
            }
            group(Distribution)
            {
                Caption = 'Distribution Settings';

                field("Distribution Channel"; Rec."Distribution Channel")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary distribution channel.';
                }
                field("Include Tavern Network"; Rec."Include Tavern Network")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether to distribute this message to the tavern network.';
                }
            }
            group(MessageContent)
            {
                Caption = 'Message Content';
                field(ContentField; MessageContentText)
                {
                    ApplicationArea = All;
                    Caption = 'Content';
                    ToolTip = 'Specifies the full content of the broadcast message.';
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        Rec.SetContent(MessageContentText);
                    end;
                }
            }
            group(DeliveryTracking)
            {
                Caption = 'Delivery Tracking';

                field("Total Recipients"; Rec."Total Recipients")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of recipients for this broadcast.';
                }
                field("Delivered Count"; Rec."Delivered Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of successfully delivered messages.';
                }
                field("In Transit Count"; Rec."In Transit Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of messages currently in transit.';
                }
                field("Failed Count"; Rec."Failed Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of messages that failed delivery.';
                }
                field("Sent Date Time"; Rec."Sent Date Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this broadcast message was sent.';
                }
            }
            part(Recipients; "Broadcast Recipients Subform")
            {
                ApplicationArea = All;
                SubPageLink = "Message No." = field("Message No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AddAllCities)
            {
                ApplicationArea = All;
                Caption = 'Add All Cities';
                ToolTip = 'Add all cities as recipients for this broadcast.';
                Image = AllLines;

                trigger OnAction()
                var
                    DistributionEngine: Codeunit "Broadcast Distribution Engine";
                begin
                    DistributionEngine.AddAllCitiesAsRecipients(Rec."Message No.");
                    CurrPage.Update(false);
                end;
            }
            action(MarkReadyToSend)
            {
                ApplicationArea = All;
                Caption = 'Mark Ready to Send';
                ToolTip = 'Mark this broadcast message as ready to send.';
                Image = Approve;

                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::Draft then begin
                        Rec.Status := Rec.Status::"Ready to Send";
                        Rec.Modify();
                        CurrPage.Update(false);
                    end;
                end;
            }
            action(Distribute)
            {
                ApplicationArea = All;
                Caption = 'Distribute Broadcast';
                ToolTip = 'Send this broadcast message to all recipients.';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    DistributionEngine: Codeunit "Broadcast Distribution Engine";
                begin
                    if Confirm('Distribute this broadcast message to all recipients?', false) then begin
                        DistributionEngine.DistributeBroadcast(Rec);
                        CurrPage.Update(false);
                        Message('Broadcast distribution initiated. Check delivery tracking for status.');
                    end;
                end;
            }
        }
    }

    var
        MessageContentText: Text;

    trigger OnAfterGetRecord()
    begin
        MessageContentText := Rec.GetContent();
    end;
}
