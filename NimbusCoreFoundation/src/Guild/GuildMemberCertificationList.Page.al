namespace Nubimancy.CoreFoundation.Guild;

page 80013 GuildMemberCertificationList
{
    Caption = 'Guild Member Certifications';
    PageType = List;
    SourceTable = GuildMemberCertification;
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = GuildMemberCertificationCard;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(GuildCode; Rec.GuildCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the guild this certification belongs to.';
                }
                field(MemberNo; Rec.MemberNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the member who holds this certification.';
                }
                field(CertificationCode; Rec.CertificationCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the certification type.';
                }
                field(CertificationDate; Rec.CertificationDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this certification was granted.';
                }
                field(ExpiryDate; Rec.ExpiryDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this certification expires.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of this certification.';
                }
            }
        }
    }
}
