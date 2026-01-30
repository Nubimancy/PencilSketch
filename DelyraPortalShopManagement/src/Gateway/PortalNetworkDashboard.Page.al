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

    layout
    {
        area(Content)
        {
            repeater(Gateways)
            {
                field("Code"; Rec."Code")
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies the unique code for the portal gateway.';
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the portal gateway.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location where this portal gateway is installed.';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the current operational status of the gateway.';
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field("Max Transfers Per Hour"; Rec."Max Transfers Per Hour")
                {
                    Caption = 'Max Transfers Per Hour';
                    ToolTip = 'Specifies the maximum number of transfers this gateway can handle per hour.';
                    ApplicationArea = All;
                }
                field("Current Hour Transfers"; Rec."Current Hour Transfers")
                {
                    Caption = 'Current Hour Transfers';
                    ToolTip = 'Specifies the number of transfers scheduled in the current hour.';
                    ApplicationArea = All;
                }
                field("Next Maintenance Date"; Rec."Next Maintenance Date")
                {
                    Caption = 'Next Maintenance Date';
                    ToolTip = 'Specifies the scheduled date for the next maintenance.';
                    ApplicationArea = All;
                }
                field("Total Transfers"; Rec."Total Transfers")
                {
                    Caption = 'Total Transfers';
                    ToolTip = 'Specifies the total number of transfers processed by this gateway.';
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
