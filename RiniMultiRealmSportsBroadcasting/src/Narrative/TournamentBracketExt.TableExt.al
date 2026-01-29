namespace Nubimancy.SportsBroadcasting.Narrative;

tableextension 55030 "Tournament Bracket Ext" extends "Tournament Bracket"
{
    fields
    {
        field(55030; "Narrative Code"; Code[20])
        {
            Caption = 'Narrative Code';
            ToolTip = 'Specifies the narrative/storyline associated with this bracket.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Season Narrative"."Narrative Code";
        }
        field(55031; "Storyline Tags"; Text[250])
        {
            Caption = 'Storyline Tags';
            ToolTip = 'Specifies storyline tags for promotional content.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55032; "Rivalry Matchup"; Boolean)
        {
            Caption = 'Rivalry Matchup';
            ToolTip = 'Specifies whether this bracket contains a rivalry matchup.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55033; "Fan Engagement Boost %"; Decimal)
        {
            Caption = 'Fan Engagement Boost %';
            ToolTip = 'Specifies the expected fan engagement boost for this bracket.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55034; "Promotional Priority"; Integer)
        {
            Caption = 'Promotional Priority';
            ToolTip = 'Specifies the promotional priority (1-10, higher is more important).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
