namespace Nubimancy.MysticalRoute.Squad;

/// <summary>
/// Subpage listing squad members for embedding on the CaravanSquadCard.
/// </summary>
page 50032 CaravanSquadMembersSubpage
{
    ApplicationArea = 'Nubimancy-Logistics';
    Caption = 'Squad Members';
    PageType = ListPart;
    SourceTable = CaravanSquadMember;

    layout
    {
        area(Content)
        {
            repeater(Members)
            {
                field(GuildCode; Rec.GuildCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the guild the member belongs to.';
                }
                field(GuildMemberNo; Rec.GuildMemberNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the guild member assigned to this squad.';
                }
                field(Role; Rec.Role)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the role this member fulfils within the squad.';
                }
                field(JoinedDate; Rec.JoinedDate)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the date this member joined the squad.';
                }
            }
        }
    }
}
