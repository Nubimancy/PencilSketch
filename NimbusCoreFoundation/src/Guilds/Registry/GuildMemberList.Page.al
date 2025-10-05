namespace Nimbus.CoreFoundation.Guilds.Registry;

/// <summary>
/// List page for Guild Members
/// </summary>
page 80012 GuildMemberList
{
    Caption = 'Guild Members';
    PageType = List;
    SourceTable = GuildMember;
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(GuildCode; Rec.GuildCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the guild code.';
                }
                field(MemberNo; Rec.MemberNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the member number.';
                }
                field(MemberName; Rec.MemberName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the member name.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the member status.';
                }
                field(MembershipLevel; Rec.MembershipLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the membership level.';
                }
                field(JoinDate; Rec.JoinDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the member joined.';
                }
                field(ContactEmail; Rec.ContactEmail)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contact email.';
                }
                field(CertificationNo; Rec.CertificationNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the certification number.';
                }
            }
        }
    }
}
