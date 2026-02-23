namespace Nubimancy.EnchantRefresh.Authentication;

page 60053 AuthCertificateFactBox
{
    ApplicationArea = All;
    Caption = 'Authentication Certificates';
    PageType = ListPart;
    SourceTable = AuthenticationCertificate;
    UsageCategory = None;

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
                field("Certificate Date"; Rec.CertificateDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the certificate was issued.';
                }
                field("Valid Until"; Rec.ValidUntil)
                {
                    ApplicationArea = All;
                    StyleExpr = ValidityStyleExpr;
                    ToolTip = 'Specifies the certificate validity expiry date.';
                }
                field(Revoked; Rec.Revoked)
                {
                    ApplicationArea = All;
                    StyleExpr = RevokedStyleExpr;
                    ToolTip = 'Specifies whether this certificate has been revoked.';
                }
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
