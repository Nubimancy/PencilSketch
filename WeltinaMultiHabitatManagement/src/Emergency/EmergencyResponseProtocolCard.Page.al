namespace Nubimancy.MultiHabitat.Emergency;

/// <summary>
/// Card page for configuring a single emergency response protocol. Allows
/// detailed editing of SLA hours, all three escalation levels, notification
/// method, and activation status.
/// </summary>
page 58022 "Emergency Response Protocol Card"
{
    Caption = 'Emergency Response Protocol';
    PageType = Card;
    SourceTable = "Emergency Response Protocol";
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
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
                field(Active; Rec.Active)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies whether this protocol is active.';
                }
                field(SLAHours; Rec.SLAHours)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the maximum response time in hours before escalation.';
                }
                field(NotificationMethod; Rec.NotificationMethod)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies how alerts are dispatched for this protocol.';
                }
            }
            group(EscalationChain)
            {
                Caption = 'Escalation Chain';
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
            }
            group(Additional)
            {
                Caption = 'Notes';
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    MultiLine = true;
                    ToolTip = 'Specifies special instructions or context for this protocol.';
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
                ToolTip = 'View emergency alert log entries for this protocol.';
                RunObject = page "Emergency Alert Log List";
                RunPageLink = "Protocol No." = field(ProtocolNo.);
            }
        }
    }
}
