namespace Nubimancy.SportsBroadcasting.Narrative;

using Nubimancy.Tournament.Match;

tableextension 55102 "Tournament Bracket Narrative Ext" extends "Tournament Bracket"
{
    fields
    {
        field(55000; "Narrative Entry No."; Integer)
        {
            Caption = 'Narrative Entry No.';
            ToolTip = 'Specifies the season narrative associated with this bracket slot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Season Narrative"."Entry No.";
        }
        field(55001; "Storyline Tags"; Text[250])
        {
            Caption = 'Storyline Tags';
            ToolTip = 'Specifies storyline and narrative tags for promotional content.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55002; "Rivalry Flag"; Boolean)
        {
            Caption = 'Rivalry Flag';
            ToolTip = 'Specifies whether this bracket slot involves a known rivalry matchup.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55003; "Promotional Priority"; Integer)
        {
            Caption = 'Promotional Priority';
            ToolTip = 'Specifies the promotional priority for this bracket slot (1 = highest).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
    }
}
