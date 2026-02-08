namespace Nubimancy.CoreFoundation.Guild;

table 80013 GuildMemberCertification
{
    Caption = 'Guild Member Certification';
    DataClassification = CustomerContent;

    fields
    {
        field(1; GuildCode; Code[20])
        {
            Caption = 'Guild Code';
            TableRelation = GuildMember."Guild Code";
            ToolTip = 'Specifies the guild this certification belongs to.';
        }
        field(2; MemberNo; Code[20])
        {
            Caption = 'Member No.';
            TableRelation = GuildMember."Member No." where("Guild Code" = field(GuildCode));
            ToolTip = 'Specifies the member who holds this certification.';
        }
        field(3; CertificationCode; Code[20])
        {
            Caption = 'Certification Code';
            TableRelation = GuildCertification."Code";
            ToolTip = 'Specifies the certification type.';
        }
        field(10; CertificationDate; Date)
        {
            Caption = 'Certification Date';
            ToolTip = 'Specifies when this certification was granted.';
        }
        field(20; ExpiryDate; Date)
        {
            Caption = 'Expiry Date';
            ToolTip = 'Specifies when this certification expires.';
        }
        field(30; Status; Enum CertificationStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this certification.';
        }
    }

    keys
    {
        key(PK; GuildCode, MemberNo, CertificationCode)
        {
            Clustered = true;
        }
        key(ByCertification; CertificationCode, Status)
        {
        }
        key(ByExpiry; ExpiryDate, Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; CertificationCode, MemberNo, Status)
        {
        }
    }
}
