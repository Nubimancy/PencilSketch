namespace Nubimancy.MysticalRoute.Squad;

using Nubimancy.CoreFoundation.Guild;

/// <summary>
/// Groups guild-member captains into named squads with a base location and active status.
/// Referenced by route headers and downstream tasks such as nearest-squad routing and guard assignment.
/// </summary>
table 50018 CaravanSquad
{
    Caption = 'Caravan Squad';
    DataClassification = CustomerContent;
    LookupPageId = CaravanSquadList;
    DrillDownPageId = CaravanSquadList;

    fields
    {
        field(1; SquadNo; Code[20])
        {
            Caption = 'Squad No.';
            ToolTip = 'Specifies the unique identifier for this caravan squad.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; SquadName; Text[100])
        {
            Caption = 'Squad Name';
            ToolTip = 'Specifies the name of the caravan squad.';
            DataClassification = CustomerContent;
        }
        field(10; BaseLocationCode; Code[10])
        {
            Caption = 'Base Location Code';
            ToolTip = 'Specifies the home base location for this squad.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(11; CaptainGuildCode; Code[20])
        {
            Caption = 'Captain Guild Code';
            ToolTip = 'Specifies the guild this squad captain belongs to.';
            DataClassification = CustomerContent;
            TableRelation = Guild.Code;
        }
        field(12; CaptainMemberNo; Code[20])
        {
            Caption = 'Captain Member No.';
            ToolTip = 'Specifies the guild member who leads this squad.';
            DataClassification = CustomerContent;
            TableRelation = "Guild Member"."Member No." where("Guild Code" = field(CaptainGuildCode));
        }
        field(20; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether this squad is currently active and available for route assignment.';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(30; FormationDate; Date)
        {
            Caption = 'Formation Date';
            ToolTip = 'Specifies the date this squad was formed.';
            DataClassification = CustomerContent;
        }
        field(40; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about this squad.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; SquadNo)
        {
            Clustered = true;
        }
        key(ActiveKey; Active)
        {
        }
        key(BaseLocationKey; BaseLocationCode)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; SquadNo, SquadName, BaseLocationCode, Active)
        {
        }
    }
}
