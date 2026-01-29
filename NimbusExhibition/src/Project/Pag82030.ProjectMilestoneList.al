namespace Nubimancy.Exhibition.Project;

page 82030 "Project Milestone List"
{
    Caption = 'Project Milestone List';
    PageType = ListPart;
    SourceTable = "Project Milestone";
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Sequence Order"; Rec."Sequence Order")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order in which this milestone should be completed.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the milestone.';
                }
                field("Milestone Date"; Rec."Milestone Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the planned date for this milestone.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the milestone.';
                }
                field("Completed Date"; Rec."Completed Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when this milestone was completed.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional notes or comments about this milestone.';
                }
            }
        }
    }
}
