namespace Nubimancy.Tournament.Structure;

using Nubimancy.Exhibition.Event;
using Nubimancy.Tournament.Arena;

tableextension 53010 "Event Header - Tournament Ext." extends "Event Header"
{
    fields
    {
        field(53010; "Arena Type"; Enum "Arena Type")
        {
            Caption = 'Arena Type';
            ToolTip = 'Specifies the arena type for this tournament event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53011; "Arena Profile Code"; Code[20])
        {
            Caption = 'Arena Profile Code';
            ToolTip = 'Specifies the arena profile for this tournament event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Arena Profile".Code;
        }
        field(53012; "Environmental Status"; Enum "Environmental Severity")
        {
            Caption = 'Environmental Status';
            ToolTip = 'Specifies the current environmental status of the arena for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53013; "Tournament Template Code"; Code[20])
        {
            Caption = 'Tournament Template Code';
            ToolTip = 'Specifies the tournament template used for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Tournament Template".Code;
        }
        field(53014; "Bracket Generated"; Boolean)
        {
            Caption = 'Bracket Generated';
            ToolTip = 'Specifies whether the tournament bracket has been generated for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53015; "Season Code"; Code[20])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season this tournament event belongs to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
