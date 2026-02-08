namespace Nubimancy.Manufacturing.Quality;

page 83030 "Quality Dashboard"
{
    Caption = 'Quality Dashboard';
    PageType = List;
    AboutTitle = 'About Quality Dashboard';
    AboutText = 'View and manage quality measurements for production orders. Use filters to find measurements by production order, checkpoint, result, or date. Monitor quality results and view checkpoint details.';
    SourceTable = "Quality Measurement";
    UsageCategory = Lists;
    ApplicationArea = All;
    CardPageId = "Quality Dashboard";

    layout
    {
        area(Content)
        {
            repeater(Measurements)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number for the quality measurement.';
                }
                field("Production Order No."; Rec."Production Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the production order number being measured.';
                }
                field("Checkpoint Code"; Rec."Checkpoint Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality checkpoint being measured.';
                }
                field("Measurement Value"; Rec."Measurement Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the measured value for this checkpoint.';
                }
                field("Quality Result"; Rec."Quality Result")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the result of the quality measurement.';
                }
                field("Measured Date"; Rec."Measured Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the measurement was taken.';
                }
                field("Measured By"; Rec."Measured By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who performed the measurement.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional notes about the measurement.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ShowCheckpoint)
            {
                ApplicationArea = All;
                Caption = 'Show Checkpoint';
                ToolTip = 'Opens the quality checkpoint card.';
                Image = QualificationOverview;
                RunObject = page "Quality Checkpoint List";
                RunPageLink = Code = field("Checkpoint Code");
            }
        }
    }
}
