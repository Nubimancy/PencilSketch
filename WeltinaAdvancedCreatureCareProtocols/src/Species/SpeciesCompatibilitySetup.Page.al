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
                }
                field("Species Code B"; Rec."Species Code B")
                {
                    ApplicationArea = All;
                }
                field("Compatibility Rating"; Rec."Compatibility Rating")
                {
                    ApplicationArea = All;
                }
                field("Rating Reason"; Rec."Rating Reason")
                {
                    ApplicationArea = All;
                }
                field("Diet Compatible"; Rec."Diet Compatible")
                {
                    ApplicationArea = All;
                }
                field("Temperature Compatible"; Rec."Temperature Compatible")
                {
                    ApplicationArea = All;
                }
                field("Temperament Compatible"; Rec."Temperament Compatible")
                {
                    ApplicationArea = All;
                }
                field("Supervision Notes"; Rec."Supervision Notes")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
