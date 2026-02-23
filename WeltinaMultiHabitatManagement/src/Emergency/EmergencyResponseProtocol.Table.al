namespace Nubimancy.MultiHabitat.Emergency;

/// <summary>
/// Defines standard SLA hours, escalation chains, and notification targets for each
/// recognised incident type. Referenced by EmergencyAlertNotifier to automatically
/// determine the correct protocol when a new EmergencyResponse warden mission is created.
/// </summary>
table 58021 EmergencyResponseProtocol
{
    Caption = 'Emergency Response Protocol';
    DataClassification = CustomerContent;
    DrillDownPageId = "Emergency Response Protocol List";
    LookupPageId = "Emergency Response Protocol List";

    fields
    {
        field(1; ProtocolNo.; Code[20])
        {
            Caption = 'Protocol No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique protocol number.';
        }
        field(2; IncidentType; Text[100])
        {
            Caption = 'Incident Type';
            NotBlank = true;
            ToolTip = 'Specifies the incident type this protocol governs (e.g., CreatureEscape, HabitatFailure, WardenInjury, WildfireRisk, FloodRisk).';
        }
        field(10; SLAHours; Decimal)
        {
            Caption = 'SLA Hours';
            DecimalPlaces = 1;
            MinValue = 0;
            ToolTip = 'Specifies the maximum response time in hours for this incident type before escalation.';
        }
        field(20; EscalationLevel1; Text[100])
        {
            Caption = 'Escalation Level 1';
            ToolTip = 'Specifies the first escalation contact (e.g., On-Duty Warden Lead, Habitat Manager).';
        }
        field(21; EscalationLevel2; Text[100])
        {
            Caption = 'Escalation Level 2';
            ToolTip = 'Specifies the second escalation contact if Level 1 does not respond within SLA.';
        }
        field(22; EscalationLevel3; Text[100])
        {
            Caption = 'Escalation Level 3';
            ToolTip = 'Specifies the final escalation contact (e.g., Weltina Boons, External Authority).';
        }
        field(30; NotificationMethod; Text[100])
        {
            Caption = 'Notification Method';
            ToolTip = 'Specifies the notification method (e.g., MagicalScroll, RuneAlert, DrumSignal, PortalMessage).';
        }
        field(40; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether this protocol is currently active and in use.';
        }
        field(50; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional context or special instructions for this protocol.';
        }
    }

    keys
    {
        key(PK; ProtocolNo.)
        {
            Clustered = true;
        }
        key(IncidentTypeKey; IncidentType)
        {
        }
        key(ActiveKey; Active, IncidentType)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ProtocolNo., IncidentType, SLAHours, Active)
        {
        }
        fieldgroup(Brick; ProtocolNo., IncidentType, SLAHours, NotificationMethod, Active)
        {
        }
    }
}
