namespace Nubimancy.AleQuality.Quality;

page 62046 "Quality Checkpoint List"
{
    ApplicationArea = All;
    Caption = 'Quality Checkpoint List';
    PageType = List;
    AboutTitle = 'About Quality Checkpoints';
    AboutText = 'Configure quality checkpoints for ale testing at various locations. Define required measurements including taste profile, purity score, potency rating, and preservation checks.';
    SourceTable = "Quality Checkpoint";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the checkpoint code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the checkpoint description.';
                }
                field("Checkpoint Type"; Rec."Checkpoint Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the checkpoint type.';
                }
                field("Sequence No."; Rec."Sequence No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the checkpoint sequence.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the associated location.';
                }
                field("Requires Taste Profile"; Rec."Requires Taste Profile")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if taste profile is required.';
                }
                field("Requires Purity Score"; Rec."Requires Purity Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if purity score is required.';
                }
                field("Requires Potency Rating"; Rec."Requires Potency Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if potency rating is required.';
                }
                field("Requires Preservation Check"; Rec."Requires Preservation Check")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if preservation check is required.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
}
