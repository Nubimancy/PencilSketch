namespace Nimbus.CoreFoundation.Guilds.Registry;

/// <summary>
/// Card page for Guild
/// </summary>
page 80011 GuildCard
{
    Caption = 'Guild Card';
    PageType = Card;
    SourceTable = Guild;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the guild code.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the guild name.';
                }
                field(GuildType; Rec.GuildType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of guild.';
                }
                field(FoundedDate; Rec.FoundedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the guild was founded.';
                }
            }
            group(Location)
            {
                Caption = 'Location';

                field(HeadquartersCityCode; Rec.HeadquartersCityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city where guild headquarters is located.';
                }
            }
            group(Leadership)
            {
                Caption = 'Leadership';

                field(GuildMasterName; Rec.GuildMasterName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the guild master.';
                }
                field(GuildMasterContact; Rec.GuildMasterContact)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies contact information for the guild master.';
                }
            }
            group(Membership)
            {
                Caption = 'Membership';

                field(MembershipFee; Rec.MembershipFee)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the membership fee amount.';
                }
                field(RequiresCertification; Rec.RequiresCertification)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this guild requires certification.';
                }
                field(CertificationAuthority; Rec.CertificationAuthority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the certification authority.';
                }
                field(ActiveMemberCount; Rec.ActiveMemberCount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of active guild members.';
                }
            }
            group(Status)
            {
                Caption = 'Status';

                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this guild is blocked.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Members)
            {
                Caption = 'Members';
                Image = Team;
                RunObject = page GuildMemberList;
                RunPageLink = GuildCode = field(Code);
                ToolTip = 'View guild members.';
                ApplicationArea = All;
            }
            action(StaffAssignments)
            {
                Caption = 'Staff Assignments';
                Image = Resource;
                RunObject = page StaffAssignmentList;
                RunPageLink = GuildCode = field(Code);
                ToolTip = 'View staff assignments for this guild.';
                ApplicationArea = All;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Members_Promoted; Members)
                {
                }
                actionref(StaffAssignments_Promoted; StaffAssignments)
                {
                }
            }
        }
    }
}
