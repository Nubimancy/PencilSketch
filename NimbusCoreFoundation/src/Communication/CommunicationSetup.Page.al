namespace Nubimancy.CoreFoundation.Communication;

page 80099 CommunicationSetup
{
    ApplicationArea = All;
    Caption = 'Communication Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    AboutTitle = 'About Communication Setup';
    AboutText = 'Configure communication protocols, message routing, logging preferences, and validation settings for cross-realm and cross-business communications.';
    SourceTable = "Communication Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(DefaultProtocols)
            {
                Caption = 'Default Protocols';

                field(DefaultProtocolCode; Rec.DefaultProtocolCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default communication protocol to use when no specific protocol is selected or available.';
                }
                field(FallbackProtocolCode; Rec.FallbackProtocolCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fallback communication protocol to use when the primary protocol fails or is unavailable.';
                }
            }

            group(MessageRouting)
            {
                Caption = 'Message Routing';

                field(EnableAutomaticRouting; Rec.EnableAutomaticRouting)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the system automatically selects the best protocol based on distance, reliability, and cost.';
                }
                field(RoutingPriority; Rec.RoutingPriority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary factor for automatic protocol selection.';
                }
                field(MaxMessageRetries; Rec.MaxMessageRetries)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of retry attempts for failed message delivery.';
                }
            }

            group(LoggingPreferences)
            {
                Caption = 'Logging Preferences';

                field(EnableDetailedLogging; Rec.EnableDetailedLogging)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether detailed communication logs are created for all messages (may impact performance).';
                }
                field(LogRetentionDays; Rec.LogRetentionDays)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of days to retain communication logs before archival.';
                }
                field(LogCrossBusinessOnly; Rec.LogCrossBusinessOnly)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether to log only cross-business communications (reduces log volume).';
                }
            }

            group(PerformanceSettings)
            {
                Caption = 'Performance Settings';

                field(MaxConcurrentMessages; Rec.MaxConcurrentMessages)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of messages that can be processed simultaneously.';
                }
                field(MessageQueueTimeout; Rec.MessageQueueTimeout)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the timeout period in minutes for messages waiting in the queue before being marked as failed.';
                }
            }

            group(ValidationSettings)
            {
                Caption = 'Validation Settings';

                field(RequireDestinationValidation; Rec.RequireDestinationValidation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether destination realm codes must be validated before sending messages.';
                }
                field(AllowSameRealmCommunication; Rec.AllowSameRealmCommunication)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether messages can be sent within the same realm (source and destination are identical).';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
