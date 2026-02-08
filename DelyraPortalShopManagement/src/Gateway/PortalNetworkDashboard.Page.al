namespace Nubimancy.PortalShop.Gateway;

page 61000 "Portal Network Dashboard"
{
    Caption = 'Portal Network Dashboard';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Portal Gateway";
    CardPageId = "Gateway Maintenance Planner";
    Editable = false;
    AboutTitle = 'Monitor portal gateway network';
    AboutText = 'Oversee the entire portal gateway network connecting shop locations. Monitor gateway status, transfer capacity, maintenance schedules, and manage emergency protocols for the portal infrastructure.';

    layout
    {
        area(Content)
        {
            repeater(Gateways)
            {
                field("Code"; Rec."Code")
                {
                    Caption = 'Code';
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    Caption = 'Description';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field("Max Transfers Per Hour"; Rec."Max Transfers Per Hour")
                {
                    Caption = 'Max Transfers Per Hour';
                    ApplicationArea = All;
                }
                field("Current Hour Transfers"; Rec."Current Hour Transfers")
                {
                    Caption = 'Current Hour Transfers';
                    ApplicationArea = All;
                }
                field("Next Maintenance Date"; Rec."Next Maintenance Date")
                {
                    Caption = 'Next Maintenance Date';
                    ApplicationArea = All;
                }
                field("Total Transfers"; Rec."Total Transfers")
                {
                    Caption = 'Total Transfers';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(TriggerEmergency)
            {
                Caption = 'Trigger Emergency Protocol';
                ToolTip = 'Triggers the emergency protocol for the selected gateway.';
                ApplicationArea = All;
                Image = Warning;

                trigger OnAction()
                var
                    GatewayMonitor: Codeunit "Gateway Status Monitor";
                begin
                    if Confirm(ConfirmEmergencyLbl, false, Rec."Code") then
                        GatewayMonitor.TriggerEmergencyProtocol(Rec."Code");
                end;
            }
            action(SetOperational)
            {
                Caption = 'Set Operational';
                ToolTip = 'Sets the selected gateway status to Operational.';
                ApplicationArea = All;
                Image = Approve;

                trigger OnAction()
                var
                    GatewayMonitor: Codeunit "Gateway Status Monitor";
                begin
                    GatewayMonitor.SetGatewayStatus(Rec."Code", Enum::"Gateway Status"::Operational);
                end;
            }
            action(SetMaintenance)
            {
                Caption = 'Set Maintenance';
                ToolTip = 'Sets the selected gateway status to Maintenance.';
                ApplicationArea = All;
                Image = ServiceSetup;

                trigger OnAction()
                var
                    GatewayMonitor: Codeunit "Gateway Status Monitor";
                begin
                    GatewayMonitor.SetGatewayStatus(Rec."Code", Enum::"Gateway Status"::Maintenance);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(TriggerEmergency_Promoted; TriggerEmergency)
                {
                }
                actionref(SetOperational_Promoted; SetOperational)
                {
                }
                actionref(SetMaintenance_Promoted; SetMaintenance)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Operational:
                StatusStyle := 'Favorable';
            Rec.Status::Maintenance:
                StatusStyle := 'Ambiguous';
            Rec.Status::Offline, Rec.Status::Emergency:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;
    end;

    var
        StatusStyle: Text;
        ConfirmEmergencyLbl: Label 'Are you sure you want to trigger the emergency protocol for gateway %1?', Comment = '%1 = Gateway Code';
}
