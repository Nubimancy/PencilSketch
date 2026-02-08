namespace Nubimancy.Tournament.Structure;

using Nubimancy.Exhibition.Event;
using Nubimancy.Tournament.Arena;

tableextension 53010 EventHeaderTournamentExt extends "Event Header"
{
    fields
    {
        field(53010; PTEArenaType; Enum ArenaType)
        {
            Caption = 'Arena Type';
            ToolTip = 'Specifies the arena type for this tournament event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53011; PTEArenaProfileCode; Code[20])
        {
            Caption = 'Arena Profile Code';
            ToolTip = 'Specifies the arena profile for this tournament event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = ArenaProfile.Code;
        }
        field(53012; PTEEnvironmentalStatus; Enum EnvironmentalSeverity)
        {
            Caption = 'Environmental Status';
            ToolTip = 'Specifies the current environmental status of the arena for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53013; PTETournamentTemplateCode; Code[20])
        {
            Caption = 'Tournament Template Code';
            ToolTip = 'Specifies the tournament template used for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = TournamentTemplate.Code;
        }
        field(53014; PTEBracketGenerated; Boolean)
        {
            Caption = 'Bracket Generated';
            ToolTip = 'Specifies whether the tournament bracket has been generated for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53015; PTESeasonCode; Code[20])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season this tournament event belongs to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Season;
        }
    }
}
