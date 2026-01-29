namespace Nubimancy.Exhibition.Education;

using Microsoft.Service.Document;

/// <summary>
/// Extends the Service Orders page to display educational program fields
/// and provide quick access to program coordination features.
/// </summary>
pageextension 82040 "Educational Program List" extends "Service Orders"
{
    layout
    {
        addafter("Customer No.")
        {
            field("Program Type"; Rec."Program Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the type of educational program (Workshop, Course, Seminar, or Field Study).';
            }
            field("Curriculum Code"; Rec."Curriculum Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the curriculum code for this educational program.';
            }
            field("Institutional Partner"; Rec."Institutional Partner")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the name of the institutional partner collaborating on this program.';
            }
            field("Max Enrollment"; Rec."Max Enrollment")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the maximum number of participants allowed to enroll in this program.';
            }
        }
    }
}
