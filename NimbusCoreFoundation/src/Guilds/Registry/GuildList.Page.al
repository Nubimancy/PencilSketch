namespace Nimbus.CoreFoundation.Guilds.Registry;

/// <summary>
/// List page for Guilds
/// </summary>
page 80010 GuildList
{
    Caption = 'Guilds';
    PageType = List;
    SourceTable = Guild;
    CardPageId = GuildCard;
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field(HeadquartersCityCode; Rec.HeadquartersCityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city where guild headquarters is located.';
                }
                field(GuildMasterName; Rec.GuildMasterName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the guild master.';
                }
                field(ActiveMemberCount; Rec.ActiveMemberCount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of active guild members.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this guild is blocked.';
                }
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
