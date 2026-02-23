namespace Nubimancy.EnchantRefresh.Authentication;

page 60054 AuthCertificateList
{
    ApplicationArea = All;
    Caption = 'Authentication Certificates';
    PageType = List;
    AboutTitle = 'Browse authentication certificates';
    AboutText = 'View all DIM-CERT authentication certificates issued by Delyra''s workshop. Filter by validity, revocation status, or linked authentication request.';
    SourceTable = AuthenticationCertificate;
    SourceTableView = sorting(CertificateDate);
    UsageCategory = Lists;

    var
        ValidityStyleExpr: Text;
        RevokedStyleExpr: Text;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Certificate No."; Rec.CertificateNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the certificate number.';
                }
                field("Auth Request No."; Rec.AuthRequestNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the authentication request this certificate was issued for.';
                }
                field(Result; Rec.Result)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the authentication result.';
                }
                field("Certificate Date"; Rec.CertificateDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the certificate was issued.';
                }
                field("Issued By"; Rec.IssuedBy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchanter who issued this certificate.';
                }
                field("Valid Until"; Rec.ValidUntil)
                {
                    ApplicationArea = All;
                    StyleExpr = ValidityStyleExpr;
                    ToolTip = 'Specifies the date until which this certificate is valid.';
                }
                field(Revoked; Rec.Revoked)
                {
                    ApplicationArea = All;
                    StyleExpr = RevokedStyleExpr;
                    ToolTip = 'Specifies whether this certificate has been revoked.';
                }
                field("Revoked Date"; Rec.RevokedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date this certificate was revoked.';
                }
                field("Authentication Scope"; Rec.AuthenticationScope)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the authentication scope covered by this certificate.';
                }
                field("Certificate Fee"; Rec.CertificateFee)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fee charged for this certificate.';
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
            action(RevokeCertificate)
            {
                ApplicationArea = All;
                Caption = 'Revoke Certificate';
                Enabled = not Rec.Revoked;
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Revokes the selected authentication certificate. The linked authentication request is also updated to Revoked.';

                trigger OnAction()
                begin
                    if not Confirm('Revoke certificate %1? The linked authentication request will also be updated.', false, Rec.CertificateNo) then
                        exit;
                    Rec.Revoke('Manually revoked');
                    CurrPage.Update(false);
                end;
            }
        }
        area(Navigation)
        {
            action(ViewAuthRequest)
            {
                ApplicationArea = All;
                Caption = 'View Auth Request';
                Image = Document;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Opens the authentication request linked to this certificate.';

                trigger OnAction()
                var
                    AuthRequest: Record ExternalAuthRequest;
                begin
                    if AuthRequest.Get(Rec.AuthRequestNo) then
                        Page.Run(Page::ExternalAuthRequestCard, AuthRequest);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec.Revoked then begin
            ValidityStyleExpr := 'Unfavorable';
            RevokedStyleExpr := 'Unfavorable';
        end else begin
            RevokedStyleExpr := 'Standard';
            if (Rec.ValidUntil <> 0D) and (Rec.ValidUntil < Today()) then
                ValidityStyleExpr := 'Unfavorable'
            else if (Rec.ValidUntil <> 0D) and (Rec.ValidUntil <= Today() + 30) then
                ValidityStyleExpr := 'Attention'
            else
                ValidityStyleExpr := 'Favorable';
        end;
    end;
}
