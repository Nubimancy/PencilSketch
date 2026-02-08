namespace Nubimancy.Manufacturing.Quality;

page 83031 "Quality Checkpoint List"
{
    Caption = 'Quality Checkpoint List';
    PageType = List;
    AboutTitle = 'About Quality Checkpoints';
    AboutText = 'View and manage quality checkpoints. Use filters to find checkpoints by type, mandatory status, or sequence order. Configure thresholds, measurement units, and view related measurements.';
    SourceTable = "Quality Checkpoint";
    UsageCategory = Lists;
    ApplicationArea = All;
    CardPageId = "Quality Checkpoint List";

    layout
    {
        area(Content)
        {
            repeater(Checkpoints)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for the quality checkpoint.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the quality checkpoint.';
                }
                field("Check Type"; Rec."Check Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of quality check to be performed.';
                }
                field("Pass Threshold"; Rec."Pass Threshold")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum threshold value for passing the quality check.';
                }
                field("Fail Threshold"; Rec."Fail Threshold")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum threshold value before the quality check fails.';
                }
                field("Measurement Unit"; Rec."Measurement Unit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit of measurement for the quality check.';
                }
                field(Mandatory; Rec.Mandatory)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this quality checkpoint is mandatory.';
                }
                field("Sequence Order"; Rec."Sequence Order")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order in which this checkpoint should be performed.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ViewMeasurements)
            {
                ApplicationArea = All;
                Caption = 'View Measurements';
                ToolTip = 'View all measurements for this checkpoint.';
                Image = QualificationOverview;
                RunObject = page "Quality Dashboard";
                RunPageLink = "Checkpoint Code" = field(Code);
            }
        }
    }
}
