namespace Nubimancy.CreatureCare.Species;

page 56002 "Species Compatibility Setup"
{
    ApplicationArea = All;
    Caption = 'Species Compatibility Setup';
    PageType = List;
    SourceTable = "Species Compatibility Matrix";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Species Code A"; Rec."Species Code A")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the first species in the compatibility pairing.';
                }
                field("Species Code B"; Rec."Species Code B")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the second species in the compatibility pairing.';
                }
                field("Compatibility Rating"; Rec."Compatibility Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the safety rating for housing these species together.';
                }
                field("Rating Reason"; Rec."Rating Reason")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reason for the assigned compatibility rating.';
                }
                field("Diet Compatible"; Rec."Diet Compatible")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the two species have compatible dietary needs.';
                }
                field("Temperature Compatible"; Rec."Temperature Compatible")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the two species have overlapping temperature requirements.';
                }
                field("Temperament Compatible"; Rec."Temperament Compatible")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the two species have compatible temperaments.';
                }
                field("Supervision Notes"; Rec."Supervision Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any supervision requirements when these species share an enclosure.';
                }
            }
        }
    }
}
