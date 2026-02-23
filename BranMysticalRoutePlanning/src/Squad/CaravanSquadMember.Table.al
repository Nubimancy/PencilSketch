namespace Nubimancy.MysticalRoute.Squad;

using Nubimancy.CoreFoundation.Guild;

/// <summary>
/// Junction table linking guild members to a caravan squad with role and join date.
/// Multiple members can belong to one squad; a member may belong to multiple squads.
/// </summary>
table 50019 CaravanSquadMember
{
    Caption = 'Caravan Squad Member';
    DataClassification = CustomerContent;

    fields
    {
        field(1; SquadNo; Code[20])
        {
            Caption = 'Squad No.';
            ToolTip = 'Specifies the squad this membership record belongs to.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = CaravanSquad.SquadNo;
        }
        field(2; GuildCode; Code[20])
        {
            Caption = 'Guild Code';
            ToolTip = 'Specifies the guild the member belongs to.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = Guild.Code;
        }
        field(3; GuildMemberNo; Code[20])
        {
            Caption = 'Guild Member No.';
            ToolTip = 'Specifies the guild member assigned to this squad.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "Guild Member"."Member No." where("Guild Code" = field(GuildCode));
        }
        field(10; Role; Text[50])
        {
            Caption = 'Role';
            ToolTip = 'Specifies the role this member fulfils within the squad (e.g. Captain, Navigator, Guard).';
            DataClassification = CustomerContent;
        }
        field(20; JoinedDate; Date)
        {
            Caption = 'Joined Date';
            ToolTip = 'Specifies the date this member joined the squad.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; SquadNo, GuildCode, GuildMemberNo)
        {
            Clustered = true;
        }
        key(MemberKey; GuildCode, GuildMemberNo)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; SquadNo, GuildCode, GuildMemberNo, Role)
        {
        }
    }
}
