namespace Nubimancy.MultiHabitat.Emergency;

/// <summary>
/// List page for viewing emergency alert log entries. Provides an audit trail of all
/// emergency alerts dispatched by EmergencyAlertNotifier, showing mission, protocol,
/// recipients, dispatch time, and acknowledgement status.
/// </summary>
page 58023 "Emergency Alert Log List"
{
    Caption = 'Emergency Alert Log';
    PageType = List;
    SourceTable = "Emergency Alert Log";
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Alerts)
            {
                field(AlertNo; Rec."Alert No.")
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique alert number.';
                }
                field(MissionNo; Rec."Mission No.")
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the warden mission that triggered this alert.';
                }
                field(ProtocolNo; Rec."Protocol No.")
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the protocol that governed this alert.';
                }
                field(IncidentType; Rec.IncidentType)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the incident type.';
                }
                field(SLAHours; Rec.SLAHours)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the SLA hours for this incident.';
                }
                field(AlertSentDateTime; Rec.AlertSentDateTime)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies when the alert was dispatched.';
                }
                field(Recipients; Rec.Recipients)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies who was notified.';
                }
                field(NotificationMethod; Rec.NotificationMethod)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the notification method used.';
                }
                field(Acknowledged; Rec.Acknowledged)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies whether this alert has been acknowledged.';
                    StyleExpr = AcknowledgementStyle;
                }
                field(AcknowledgedBy; Rec.AcknowledgedBy)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies who acknowledged this alert.';
                }
                field(AcknowledgedDateTime; Rec.AcknowledgedDateTime)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies when the alert was acknowledged.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AcknowledgeAlert)
            {
                Caption = 'Acknowledge';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Approve;
                ToolTip = 'Mark the selected alert as acknowledged.';
                Enabled = not Rec.Acknowledged;

                trigger OnAction()
                begin
                    Rec.Acknowledged := true;
                    Rec.AcknowledgedBy := UserId();
                    Rec.AcknowledgedDateTime := CurrentDateTime();
                    Rec.Modify(true);
                end;
            }
        }
    }

    var
        AcknowledgementStyle: Text;

    trigger OnAfterGetRecord()
    begin
        if Rec.Acknowledged then
            AcknowledgementStyle := 'Favorable'
        else
            AcknowledgementStyle := 'Unfavorable';
    end;
}
