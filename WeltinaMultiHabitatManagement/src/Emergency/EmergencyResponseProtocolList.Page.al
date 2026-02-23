namespace Nubimancy.MultiHabitat.Emergency;

/// <summary>
/// Configuration list page for managing emergency response protocols by incident type.
/// Allows Weltina's operations team to define SLAs, escalation chains, and notification
/// methods for each incident type that can arise in warden field operations.
/// </summary>
page 58021 "Emergency Response Protocol List"
{
    Caption = 'Emergency Response Protocols';
    PageType = List;
    SourceTable = "Emergency Response Protocol";
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Administration;
    CardPageId = "Emergency Response Protocol Card";

    layout
    {
        area(Content)
        {
            repeater(Protocols)
            {
                field(ProtocolNo; Rec.ProtocolNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique protocol number.';
                }
                field(IncidentType; Rec.IncidentType)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the incident type this protocol governs.';
                }
                field(SLAHours; Rec.SLAHours)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the SLA response time in hours.';
                }
                field(EscalationLevel1; Rec.EscalationLevel1)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the first escalation contact.';
                }
                field(EscalationLevel2; Rec.EscalationLevel2)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the second escalation contact.';
                }
                field(EscalationLevel3; Rec.EscalationLevel3)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the final escalation contact.';
                }
                field(NotificationMethod; Rec.NotificationMethod)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the notification method used for alerts.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies whether this protocol is currently active.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(AlertLog)
            {
                Caption = 'Alert Log';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Log;
                ToolTip = 'View all emergency alert log entries associated with this protocol.';
                RunObject = page "Emergency Alert Log List";
                RunPageLink = "Protocol No." = field(ProtocolNo.);
            }
        }
        area(Processing)
        {
            action(Activate)
            {
                Caption = 'Activate Protocol';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Approve;
                ToolTip = 'Set the selected protocol to Active.';

                trigger OnAction()
                begin
                    Rec.Active := true;
                    Rec.Modify(true);
                end;
            }
            action(Deactivate)
            {
                Caption = 'Deactivate Protocol';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Block;
                ToolTip = 'Set the selected protocol to Inactive.';

                trigger OnAction()
                begin
                    Rec.Active := false;
                    Rec.Modify(true);
                end;
            }
        }
    }
}
