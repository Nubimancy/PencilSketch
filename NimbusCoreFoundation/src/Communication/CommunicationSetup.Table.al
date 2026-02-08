namespace Nubimancy.CoreFoundation.Communication;

table 80099 CommunicationSetup
{
    Caption = 'Communication Setup';
    DataClassification = CustomerContent;
    DrillDownPageId = "Communication Setup";
    LookupPageId = "Communication Setup";

    fields
    {
        field(1; PrimaryKey; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }

        // Default Protocol Settings
        field(10; DefaultProtocolCode; Code[20])
        {
            Caption = 'Default Protocol Code';
            ToolTip = 'Specifies the default communication protocol to use when no specific protocol is selected or available.';
            TableRelation = CommunicationProtocol.Code where(Active = const(true));
        }
        field(11; FallbackProtocolCode; Code[20])
        {
            Caption = 'Fallback Protocol Code';
            ToolTip = 'Specifies the fallback communication protocol to use when the primary protocol fails or is unavailable.';
            TableRelation = CommunicationProtocol.Code where(Active = const(true));
        }

        // Message Routing Configuration
        field(20; EnableAutomaticRouting; Boolean)
        {
            Caption = 'Enable Automatic Routing';
            ToolTip = 'Specifies whether the system automatically selects the best protocol based on distance, reliability, and cost.';
            InitValue = true;
        }
        field(21; RoutingPriority; Option)
        {
            Caption = 'Routing Priority';
            ToolTip = 'Specifies the primary factor for automatic protocol selection: Reliability (most reliable), Speed (fastest), Cost (cheapest).';
            OptionMembers = Reliability,Speed,Cost;
            OptionCaption = 'Reliability,Speed,Cost';
        }
        field(22; MaxMessageRetries; Integer)
        {
            Caption = 'Max Message Retries';
            ToolTip = 'Specifies the maximum number of retry attempts for failed message delivery.';
            InitValue = 3;
            MinValue = 0;
            MaxValue = 10;
        }

        // Logging Preferences
        field(30; EnableDetailedLogging; Boolean)
        {
            Caption = 'Enable Detailed Logging';
            ToolTip = 'Specifies whether detailed communication logs are created for all messages (may impact performance).';
            InitValue = true;
        }
        field(31; LogRetentionDays; Integer)
        {
            Caption = 'Log Retention (Days)';
            ToolTip = 'Specifies the number of days to retain communication logs before archival.';
            InitValue = 90;
            MinValue = 1;
        }
        field(32; LogCrossBusinessOnly; Boolean)
        {
            Caption = 'Log Cross-Business Only';
            ToolTip = 'Specifies whether to log only cross-business communications (reduces log volume for single-business operations).';
            InitValue = false;
        }

        // Performance Settings
        field(40; MaxConcurrentMessages; Integer)
        {
            Caption = 'Max Concurrent Messages';
            ToolTip = 'Specifies the maximum number of messages that can be processed simultaneously.';
            InitValue = 10;
            MinValue = 1;
            MaxValue = 100;
        }
        field(41; MessageQueueTimeout; Integer)
        {
            Caption = 'Message Queue Timeout (Minutes)';
            ToolTip = 'Specifies the timeout period in minutes for messages waiting in the queue before being marked as failed.';
            InitValue = 60;
            MinValue = 5;
        }

        // Validation Settings
        field(50; RequireDestinationValidation; Boolean)
        {
            Caption = 'Require Destination Validation';
            ToolTip = 'Specifies whether destination realm codes must be validated before sending messages.';
            InitValue = true;
        }
        field(51; AllowSameRealmCommunication; Boolean)
        {
            Caption = 'Allow Same Realm Communication';
            ToolTip = 'Specifies whether messages can be sent within the same realm (source and destination are identical).';
            InitValue = true;
        }
    }

    keys
    {
        key(PK; PrimaryKey)
        {
            Clustered = true;
        }
    }

    var
        RecordHasBeenRead: Boolean;

    procedure GetRecordOnce()
    begin
        if RecordHasBeenRead then
            exit;
        if not Get() then begin
            Init();
            Insert(true);
        end;
        RecordHasBeenRead := true;
    end;

    trigger OnInsert()
    begin
        TestField(PrimaryKey);
    end;

    procedure GetDefaultProtocol(): Code[20]
    begin
        GetRecordOnce();
        if DefaultProtocolCode <> '' then
            exit(DefaultProtocolCode);
        if FallbackProtocolCode <> '' then
            exit(FallbackProtocolCode);
        exit('');
    end;

    procedure ShouldLogMessage(IsCrossBusiness: Boolean): Boolean
    begin
        GetRecordOnce();
        if not EnableDetailedLogging then
            exit(false);
        if LogCrossBusinessOnly and not IsCrossBusiness then
            exit(false);
        exit(true);
    end;
}
