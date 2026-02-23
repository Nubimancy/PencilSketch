namespace Nubimancy.MultiHabitat.Emergency;

/// <summary>
/// Records each alert dispatched by EmergencyAlertNotifier when an emergency warden
/// mission is created. Provides a full audit trail of who was notified, when, and
/// which protocol governed the response.
/// </summary>
table 58022 EmergencyAlertLog
{
    Caption = 'Emergency Alert Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; AlertNo.; Code[20])
        {
            Caption = 'Alert No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique alert log number.';
        }
        field(2; MissionNo.; Code[20])
        {
            Caption = 'Mission No.';
            TableRelation = "Warden Mission".MissionNo.;
            ToolTip = 'Specifies the warden mission that triggered this emergency alert.';
        }
        field(3; ProtocolNo.; Code[20])
        {
            Caption = 'Protocol No.';
            TableRelation = "Emergency Response Protocol".ProtocolNo.;
            ToolTip = 'Specifies the emergency response protocol applied for this alert.';
        }
        field(10; AlertSentDateTime; DateTime)
        {
            Caption = 'Alert Sent Date/Time';
            Editable = false;
            ToolTip = 'Specifies the exact date and time the alert was dispatched.';
        }
        field(20; Recipients; Text[250])
        {
            Caption = 'Recipients';
            ToolTip = 'Specifies the escalation chain recipients notified by this alert.';
        }
        field(30; NotificationMethod; Text[100])
        {
            Caption = 'Notification Method';
            ToolTip = 'Specifies the method used to dispatch the alert.';
        }
        field(40; Acknowledged; Boolean)
        {
            Caption = 'Acknowledged';
            ToolTip = 'Specifies whether the alert has been acknowledged by the escalation chain.';
        }
        field(41; AcknowledgedBy; Text[100])
        {
            Caption = 'Acknowledged By';
            ToolTip = 'Specifies who acknowledged this emergency alert.';
        }
        field(42; AcknowledgedDateTime; DateTime)
        {
            Caption = 'Acknowledged Date/Time';
            ToolTip = 'Specifies when the alert was acknowledged.';
        }
        field(50; IncidentType; Text[100])
        {
            Caption = 'Incident Type';
            ToolTip = 'Specifies the incident type copied from the applied protocol at time of alert.';
        }
        field(51; SLAHours; Decimal)
        {
            Caption = 'SLA Hours';
            DecimalPlaces = 1;
            ToolTip = 'Specifies the SLA hours from the protocol at time of alert dispatch.';
        }
    }

    keys
    {
        key(PK; AlertNo.)
        {
            Clustered = true;
        }
        key(MissionKey; MissionNo.)
        {
        }
        key(SentKey; AlertSentDateTime)
        {
        }
        key(AckKey; Acknowledged, AlertSentDateTime)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; AlertNo., MissionNo., IncidentType, AlertSentDateTime, Acknowledged)
        {
        }
    }
}
