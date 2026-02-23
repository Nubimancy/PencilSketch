namespace Nubimancy.EnchantRefresh.Authentication;

table 60014 AuthenticationCertificate
{
    Caption = 'Authentication Certificate';
    DataClassification = CustomerContent;

    fields
    {
        field(1; CertificateNo; Code[20])
        {
            Caption = 'Certificate No.';
            ToolTip = 'Specifies the unique certificate number issued for a successful authentication.';
        }
        field(2; AuthRequestNo; Code[20])
        {
            Caption = 'Auth Request No.';
            DataClassification = CustomerContent;
            TableRelation = ExternalAuthRequest.RequestNo;
            ToolTip = 'Specifies the authentication request that this certificate was issued against.';
        }
        field(10; Result; Text[100])
        {
            Caption = 'Result';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the authentication result (e.g., Genuine, Counterfeit Detected, Partially Authentic).';
        }
        field(11; CertificateDate; Date)
        {
            Caption = 'Certificate Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date the certificate was issued.';
        }
        field(12; IssuedBy; Code[20])
        {
            Caption = 'Issued By';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the enchanter resource who issued this certificate.';
        }
        field(13; ValidUntil; Date)
        {
            Caption = 'Valid Until';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date until which this certificate is valid.';
        }
        field(20; Revoked; Boolean)
        {
            Caption = 'Revoked';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this certificate has been revoked.';
        }
        field(21; RevokedDate; Date)
        {
            Caption = 'Revoked Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date the certificate was revoked.';
        }
        field(22; RevocationReason; Text[250])
        {
            Caption = 'Revocation Reason';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the reason the certificate was revoked.';
        }
        field(30; AuthenticationScope; Text[100])
        {
            Caption = 'Authentication Scope';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the scope of authentication covered by this certificate.';
        }
        field(40; CertificateFee; Decimal)
        {
            Caption = 'Certificate Fee';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the fee charged for this authentication and certificate.';
        }
        field(50; Notes; Text[2048])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies any notes or additional details recorded with this certificate.';
        }
    }

    keys
    {
        key(PK; CertificateNo)
        {
            Clustered = true;
        }
        key(RequestKey; AuthRequestNo)
        {
        }
        key(ValidityKey; ValidUntil, Revoked)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; CertificateNo, AuthRequestNo, CertificateDate, Revoked)
        {
        }
    }

    /// Revokes the certificate and updates the linked authentication request.
    procedure Revoke(Reason: Text[250])
    var
        AuthRequest: Record ExternalAuthRequest;
    begin
        Rec.TestField(Revoked, false);
        Rec.Revoked := true;
        Rec.RevokedDate := Today();
        Rec.RevocationReason := Reason;
        Rec.Modify(true);

        if AuthRequest.Get(Rec.AuthRequestNo) then begin
            AuthRequest.Status := AuthRequest.Status::Revoked;
            AuthRequest.Modify(true);
        end;
    end;

    /// Returns true if the certificate is currently valid (not revoked and not expired).
    procedure IsValid(): Boolean
    begin
        if Rec.Revoked then
            exit(false);
        if (Rec.ValidUntil <> 0D) and (Rec.ValidUntil < Today()) then
            exit(false);
        exit(true);
    end;
}
