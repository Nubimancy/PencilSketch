namespace Nubimancy.MultiPlanar.Scheduling;

page 59003 "Temporal Production Scheduler"
{
    Caption = 'Temporal Production Scheduler';
    PageType = List;
    SourceTable = "Temporal Schedule";
    ApplicationArea = All;
    UsageCategory = Lists;
    AboutTitle = 'Schedule temporal production';
    AboutText = 'Schedule production orders across dimensional work centers with time acceleration. Calculate dimension days required, real-world time equivalents, manage staff rotations, and track completion status.';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                    ApplicationArea = All;
                }
                field("Production Order No."; Rec."Production Order No.")
                {
                    Caption = 'Production Order No.';
                    ToolTip = 'Specifies the production order number.';
                    ApplicationArea = All;
                }
                field("Dimensional Work Center"; Rec."Dimensional Work Center")
                {
                    Caption = 'Dimensional Work Center';
                    ToolTip = 'Specifies the dimensional work center.';
                    ApplicationArea = All;
                }
                field("Time Acceleration Ratio"; Rec."Time Acceleration Ratio")
                {
                    Caption = 'Time Acceleration Ratio';
                    ToolTip = 'Specifies the acceleration ratio.';
                    ApplicationArea = All;
                }
                field("Dimension Days Required"; Rec."Dimension Days Required")
                {
                    Caption = 'Dimension Days Required';
                    ToolTip = 'Specifies days required in pocket dimension.';
                    ApplicationArea = All;
                }
                field("Real World Days Required"; Rec."Real World Days Required")
                {
                    Caption = 'Real World Days Required';
                    ToolTip = 'Specifies real-world days required.';
                    ApplicationArea = All;
                }
                field("Real World Start Date"; Rec."Real World Start Date")
                {
                    Caption = 'Real World Start Date';
                    ToolTip = 'Specifies the real-world start date.';
                    ApplicationArea = All;
                }
                field("Real World End Date"; Rec."Real World End Date")
                {
                    Caption = 'Real World End Date';
                    ToolTip = 'Specifies the real-world end date.';
                    ApplicationArea = All;
                }
                field("Assigned Staff Code"; Rec."Assigned Staff Code")
                {
                    Caption = 'Assigned Staff Code';
                    ToolTip = 'Specifies the assigned staff.';
                    ApplicationArea = All;
                }
                field("Staff Rotation Days"; Rec."Staff Rotation Days")
                {
                    Caption = 'Staff Rotation Days';
                    ToolTip = 'Specifies staff rotation days needed.';
                    ApplicationArea = All;
                }
                field("Is Rush Order"; Rec."Is Rush Order")
                {
                    Caption = 'Is Rush Order';
                    ToolTip = 'Specifies if this is a rush order.';
                    ApplicationArea = All;
                }
                field("Is Completed"; Rec."Is Completed")
                {
                    Caption = 'Is Completed';
                    ToolTip = 'Specifies if the schedule is completed.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkCompleted)
            {
                Caption = 'Mark Completed';
                ToolTip = 'Mark the selected schedule as completed.';
                ApplicationArea = All;
                Image = Completed;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec."Is Completed" := true;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
