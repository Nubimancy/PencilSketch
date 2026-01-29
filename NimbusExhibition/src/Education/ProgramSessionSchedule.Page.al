namespace Nubimancy.Exhibition.Education;

/// <summary>
/// Displays a list of program sessions with scheduling details,
/// instructor assignments, and session status. Used as a ListPart.
/// </summary>
page 82040 "Program Session Schedule"
{
    Caption = 'Program Session Schedule';
    PageType = ListPart;
    SourceTable = "Program Session";
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            repeater(Sessions)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for this program session.';
                }
                field("Program No."; Rec."Program No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the service order number that this session is linked to.';
                }
                field("Session Date"; Rec."Session Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when this session is scheduled.';
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start time of the session.';
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end time of the session.';
                }
                field("Instructor Resource No."; Rec."Instructor Resource No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the resource number of the instructor conducting this session.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location where this session will be held.';
                }
                field(Topic; Rec.Topic)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the topic or subject matter covered in this session.';
                }
                field("Max Participants"; Rec."Max Participants")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of participants allowed in this session.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of this session (Scheduled, In Progress, Completed, or Cancelled).';
                }
            }
        }
    }
}
