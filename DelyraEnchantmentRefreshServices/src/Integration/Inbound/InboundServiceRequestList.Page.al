namespace Nubimancy.EnchantmentRefreshServices.Integration;

using Nubimancy.EnchantRefresh.Process;

page 60055 InboundServiceRequestList
{
    ApplicationArea = All;
    Caption = 'Inbound Service Requests';
    PageType = List;
    SourceTable = InboundServiceRequest;
    UsageCategory = Lists;
    AboutTitle = 'About Inbound Service Requests';
    AboutText = 'Review and manage service requests received from other hero extensions. Barrel re-enchantment requests from Thorin''s ale distribution network appear here for Delyra''s workshop team to queue and action. Acknowledge new requests and link them to Refresh Orders when work begins.';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(RequestNo; Rec.RequestNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inbound request number.';
                }
                field(SourceHero; Rec.SourceHero)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which hero''s extension submitted this request.';
                }
                field(ServiceType; Rec.ServiceType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of enchantment service requested.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current processing status.';
                    StyleExpr = StatusStyleExpr;
                }
                field(RequestedDate; Rec.RequestedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the requested service completion date.';
                }
                field(ReceivedDateTime; Rec.ReceivedDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the request was received.';
                }
                field(BarrelNo; Rec.BarrelNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the barrel number for re-enchantment requests.';
                }
                field(BarrelDescription; Rec.BarrelDescription)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the barrel description.';
                }
                field(CurrentEnchantmentType; Rec.CurrentEnchantmentType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current enchantment type on the barrel.';
                }
                field(LinkedRefreshOrderNo; Rec.LinkedRefreshOrderNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Refresh Order linked to this request.';
                }
                field(RequestedByUserID; Rec.RequestedByUserID)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the user who triggered the request.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Acknowledge)
            {
                ApplicationArea = All;
                Caption = 'Acknowledge';
                Image = Approve;
                ToolTip = 'Acknowledge this inbound service request to indicate it has been received and will be actioned.';
                Enabled = Rec.Status = Rec.Status::New;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Acknowledged;
                    Rec.Modify(true);
                end;
            }
            action(Reject)
            {
                ApplicationArea = All;
                Caption = 'Reject';
                Image = Reject;
                ToolTip = 'Reject this inbound service request.';
                Enabled = Rec.Status = Rec.Status::New;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Rejected;
                    Rec.Modify(true);
                end;
            }
        }
        area(Navigation)
        {
            action(ViewRefreshOrder)
            {
                ApplicationArea = All;
                Caption = 'Refresh Order';
                Image = Document;
                ToolTip = 'Open the linked Refresh Order for this inbound request.';
                Enabled = Rec.LinkedRefreshOrderNo <> '';

                trigger OnAction()
                var
                    RefreshOrder: Record RefreshOrder;
                begin
                    RefreshOrder.SetRange("No.", Rec.LinkedRefreshOrderNo);
                    if RefreshOrder.FindFirst() then
                        Page.Run(Page::RefreshOrderWorkspace, RefreshOrder);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::New:
                StatusStyleExpr := 'Attention';
            Rec.Status::Acknowledged,
            Rec.Status::InProgress:
                StatusStyleExpr := 'Ambiguous';
            Rec.Status::Completed:
                StatusStyleExpr := 'Favorable';
            Rec.Status::Rejected:
                StatusStyleExpr := 'Unfavorable';
            else
                StatusStyleExpr := 'None';
        end;
    end;

    var
        StatusStyleExpr: Text;
}
