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
                    ToolTip = 'Specifies the unique identifier for this enrollment record.';
                }
                field("Program No."; Rec."Program No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the service order number for the educational program.';
                }
                field("Session Entry No."; Rec."Session Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number of the program session for this enrollment.';
                }
                field("Participant Contact No."; Rec."Participant Contact No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contact number of the participant enrolled in this session.';
                }
                field("Participant Name"; Rec."Participant Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the participant enrolled in this session.';
                }
                field("Enrollment Date"; Rec."Enrollment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the participant enrolled in the session.';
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
