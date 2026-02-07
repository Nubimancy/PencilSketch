namespace Nubimancy.Exhibition.Education;

/// <summary>
/// Displays a list of program enrollments with participant information,
/// enrollment status, and completion scores. Used as a ListPart.
/// </summary>
page 82041 "Program Enrollment List"
{
    Caption = 'Program Enrollment List';
    PageType = ListPart;
    SourceTable = "Program Enrollment";
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            repeater(Enrollments)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Program No."; Rec."Program No.")
                {
                    ApplicationArea = All;
                }
                field("Session Entry No."; Rec."Session Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Participant Contact No."; Rec."Participant Contact No.")
                {
                    ApplicationArea = All;
                }
                field("Participant Name"; Rec."Participant Name")
                {
                    ApplicationArea = All;
                }
                field("Enrollment Date"; Rec."Enrollment Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enrollment status (Enrolled, Attended, Completed, or Withdrawn).';
                }
                field("Completion Score"; Rec."Completion Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the score or grade achieved by the participant upon completion.';
                }
            }
        }
    }
}
