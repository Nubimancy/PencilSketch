namespace Nubimancy.AleQuality.Quality;

page 62047 "Batch Quality Tracker"
{
    ApplicationArea = All;
    Caption = 'Batch Quality Tracker';
    PageType = List;
    AboutTitle = 'About Batch Quality Tracking';
    AboutText = 'Track quality measurements for ale batches at checkpoints. Monitor taste profile, purity scores, potency ratings, preservation status, and overall quality grades across brewery vendors.';
    SourceTable = "Batch Quality Record";
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Batch No."; Rec."Batch No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the batch number.';
                }
                field("Checkpoint Code"; Rec."Checkpoint Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality checkpoint.';
                }
                field("Measurement Date"; Rec."Measurement Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the measurement date.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the brewery vendor.';
                }
                field("Taste Profile"; Rec."Taste Profile")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the taste profile.';
                }
                field("Purity Score"; Rec."Purity Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the purity score.';
                }
                field("Potency Rating"; Rec."Potency Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the potency rating.';
                }
                field("Preservation Status %"; Rec."Preservation Status %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the preservation status.';
                }
                field("Quality Grade"; Rec."Quality Grade")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overall quality grade.';
                    StyleExpr = QualityStyleExpr;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the measurement location.';
                }
                field("Measured By"; Rec."Measured By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who measured.';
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

    trigger OnAfterGetRecord()
    begin
        case Rec."Quality Grade" of
            Rec."Quality Grade"::Premium:
                QualityStyleExpr := 'Favorable';
            Rec."Quality Grade"::Standard:
                QualityStyleExpr := 'Standard';
            Rec."Quality Grade"::Acceptable:
                QualityStyleExpr := 'Ambiguous';
            Rec."Quality Grade"::BelowStandard:
                QualityStyleExpr := 'Attention';
            Rec."Quality Grade"::Rejected:
                QualityStyleExpr := 'Unfavorable';
            else
                QualityStyleExpr := 'Standard';
        end;
    end;

    var
        QualityStyleExpr: Text;
}
