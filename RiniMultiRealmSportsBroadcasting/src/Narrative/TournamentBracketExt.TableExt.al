namespace Nubimancy.SportsBroadcasting.Narrative;

tableextension 55030 TournamentBracketExt extends "Tournament Bracket"
{
    fields
    {
        field(55030; PTENarrativeCode; Code[20])
        {
            Caption = 'Narrative Code';
            ToolTip = 'Specifies the narrative/storyline associated with this bracket.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Season Narrative"."Narrative Code";
        }
        field(55031; PTEStorylineTags; Text[250])
        {
            Caption = 'Storyline Tags';
            ToolTip = 'Specifies storyline tags for promotional content.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55032; PTERivalryMatchup; Boolean)
        {
            Caption = 'Rivalry Matchup';
            ToolTip = 'Specifies whether this bracket contains a rivalry matchup.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55033; FanEngagementBoost%; Decimal)
        {
            Caption = 'Fan Engagement Boost %';
            ToolTip = 'Specifies the expected fan engagement boost for this bracket.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55034; PTEPromotionalPriority; Integer)
        {
            Caption = 'Promotional Priority';
            ToolTip = 'Specifies the promotional priority (1-10, higher is more important).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
