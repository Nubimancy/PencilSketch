namespace Nubimancy.EnchantRefresh.Authentication;

page 60051 ExternalAuthRequestCard
{
    ApplicationArea = All;
    Caption = 'External Authentication Request';
    PageType = Card;
    AboutTitle = 'Authenticate customer-submitted items';
    AboutText = 'Manage authentication requests for items submitted by customers. Progress the request through review, optional physical inspection, and final certification or rejection. Issue DIM-CERT certificates for items verified as genuine.';
    SourceTable = ExternalAuthRequest;
    UsageCategory = None;

    var
        AuthWorkflow: Codeunit AuthRequestWorkflow;
        CanCertifyExpr: Boolean;
        CanReviewExpr: Boolean;
        CanInspectExpr: Boolean;
        CanRejectExpr: Boolean;
        StatusStyleExpr: Text;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Request No."; Rec.RequestNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique authentication request number.';
                }
                field("Customer No."; Rec.CustomerNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer who submitted the item.';
                }
                field("Customer Name"; Rec.CustomerName)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the customer name.';
                }
                field("Submission Date"; Rec.SubmissionDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the item was submitted.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StatusStyleExpr;
                    ToolTip = 'Specifies the current status of this authentication request.';
                }
            }
            group(ItemDetails)
            {
                Caption = 'Item Details';

                field("Item Description"; Rec.ItemDescription)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies the description of the item submitted for authentication.';
                }
                field("Authentication Scope"; Rec.AuthenticationScope)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scope of the authentication being performed.';
                }
                field("Estimated Fee"; Rec.EstimatedFee)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated fee for the authentication service.';
                }
            }
            group(Assignment)
            {
                Caption = 'Assignment and Inspection';

                field("Assigned Enchanter"; Rec.AssignedEnchanter)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchanter assigned to authenticate this item.';
                }
                field("Physical Inspection Date"; Rec.PhysicalInspectionDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date scheduled for physical inspection.';
                }
                field("Physical Inspection Location"; Rec.PhysicalInspectionLocation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location of the physical inspection.';
                }
            }
            group(NotesGroup)
            {
                Caption = 'Notes';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies additional notes for this authentication request.';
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
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(StartReview)
            {
                ApplicationArea = All;
                Caption = 'Start Review';
                Enabled = CanReviewExpr;
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Assigns the enchanter and moves the request to In Review status.';

                trigger OnAction()
                begin
                    AuthWorkflow.AssignAndStartReview(Rec, Rec.AssignedEnchanter);
                    CurrPage.Update(false);
                end;
            }
            action(RequestInspection)
            {
                ApplicationArea = All;
                Caption = 'Request Physical Inspection';
                Enabled = CanInspectExpr;
                Image = Track;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Flags that a physical inspection is required before certification can proceed.';

                trigger OnAction()
                begin
                    AuthWorkflow.RequestPhysicalInspection(Rec, Rec.PhysicalInspectionDate, Rec.PhysicalInspectionLocation);
                    CurrPage.Update(false);
                end;
            }
            action(CertifyRequest)
            {
                ApplicationArea = All;
                Caption = 'Certify';
                Enabled = CanCertifyExpr;
                Image = Certificate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Certifies the item as authentic and issues a DIM-CERT authentication certificate valid for one year.';

                trigger OnAction()
                var
                    NewCertNo: Code[20];
                begin
                    NewCertNo := AuthWorkflow.CertifyRequest(Rec, 'Genuine', 365);
                    CurrPage.Update(false);
                    Message('Certificate %1 has been issued.', NewCertNo);
                end;
            }
            action(RejectRequest)
            {
                ApplicationArea = All;
                Caption = 'Reject';
                Enabled = CanRejectExpr;
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Rejects the authentication request.';

                trigger OnAction()
                begin
                    if not Confirm('Reject authentication request %1? This action cannot be undone.', false, Rec.RequestNo) then
                        exit;
                    AuthWorkflow.RejectRequest(Rec, '');
                    CurrPage.Update(false);
                end;
            }
        }
        area(Navigation)
        {
            action(Certificates)
            {
                ApplicationArea = All;
                Caption = 'Certificates';
                Image = Certificate;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = page AuthCertificateList;
                RunPageLink = AuthRequestNo = field(RequestNo);
                ToolTip = 'View authentication certificates issued for this request.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdatePageState();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdatePageState();
    end;

    local procedure UpdatePageState()
    begin
        CanReviewExpr := Rec.Status = Rec.Status::Submitted;
        CanInspectExpr := Rec.Status = Rec.Status::InReview;
        CanCertifyExpr := Rec.Status in [Rec.Status::InReview, Rec.Status::AwaitingPhysicalInspection];
        CanRejectExpr := not (Rec.Status in [Rec.Status::Certified, Rec.Status::Rejected, Rec.Status::Revoked]);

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
