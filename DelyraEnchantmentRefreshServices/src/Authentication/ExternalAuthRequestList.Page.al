namespace Nubimancy.EnchantRefresh.Authentication;

page 60052 ExternalAuthRequestList
{
    ApplicationArea = All;
    Caption = 'External Authentication Requests';
    CardPageId = ExternalAuthRequestCard;
    PageType = List;
    AboutTitle = 'Browse authentication requests';
    AboutText = 'View and manage all external authentication requests. Filter by status to find requests awaiting review, physical inspection, or certification.';
    SourceTable = ExternalAuthRequest;
    SourceTableView = sorting(Status, SubmissionDate);
    UsageCategory = Lists;

    var
        StatusStyleExpr: Text;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Request No."; Rec.RequestNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the authentication request number.';
                }
                field("Customer No."; Rec.CustomerNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer who submitted the item.';
                }
                field("Customer Name"; Rec.CustomerName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer name.';
                }
                field("Submission Date"; Rec.SubmissionDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the submission date.';
                }
                field("Item Description"; Rec.ItemDescription)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item submitted for authentication.';
                }
                field("Authentication Scope"; Rec.AuthenticationScope)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the authentication scope.';
                }
                field("Assigned Enchanter"; Rec.AssignedEnchanter)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assigned authenticating enchanter.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyleExpr;
                    ToolTip = 'Specifies the current status.';
                }
                field("Estimated Fee"; Rec.EstimatedFee)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated fee.';
                }
            }
        }
        area(FactBoxes)
        {
            part(CertificateFactBox; AuthCertificateFactBox)
            {
                ApplicationArea = All;
                Caption = 'Certificates';
                SubPageLink = AuthRequestNo = field(RequestNo);
            }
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
            action(NewRequest)
            {
                ApplicationArea = All;
                Caption = 'New Request';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                RunObject = page ExternalAuthRequestCard;
                RunPageMode = Create;
                ToolTip = 'Creates a new external authentication request.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Certified:
                StatusStyleExpr := 'Favorable';
            Rec.Status::Rejected,
            Rec.Status::Revoked:
                StatusStyleExpr := 'Unfavorable';
            Rec.Status::AwaitingPhysicalInspection:
                StatusStyleExpr := 'Attention';
            else
                StatusStyleExpr := 'Standard';
        end;
    end;
}
