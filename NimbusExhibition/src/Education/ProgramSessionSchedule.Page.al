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
                }
                field("Program No."; Rec."Program No.")
                {
                    ApplicationArea = All;
                }
                field("Session Date"; Rec."Session Date")
                {
                    ApplicationArea = All;
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                }
                field("Instructor Resource No."; Rec."Instructor Resource No.")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field(Topic; Rec.Topic)
                {
                    ApplicationArea = All;
                }
                field("Max Participants"; Rec."Max Participants")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
