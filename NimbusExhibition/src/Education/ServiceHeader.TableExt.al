namespace Nubimancy.Exhibition.Education;

using Microsoft.Service.Document;

/// <summary>
/// Extends Service Header table to support educational program coordination
/// for workshops, courses, seminars, and field studies.
/// </summary>
tableextension 82030 "Educational Program Header" extends "Service Header"
{
    fields
    {
        field(82020; "Program Type"; Option)
        {
            Caption = 'Program Type';
            ToolTip = 'Specifies the type of educational program (Workshop, Course, Seminar, or Field Study).';
            DataClassification = CustomerContent;
            OptionMembers = " ",Workshop,Course,Seminar,FieldStudy;
            OptionCaption = ' ,Workshop,Course,Seminar,Field Study';
        }
        field(82021; "Curriculum Code"; Code[20])
        {
            Caption = 'Curriculum Code';
            ToolTip = 'Specifies the curriculum code for this educational program.';
            DataClassification = CustomerContent;
        }
        field(82022; "Institutional Partner"; Text[100])
        {
            Caption = 'Institutional Partner';
            ToolTip = 'Specifies the name of the institutional partner collaborating on this program.';
            DataClassification = CustomerContent;
        }
        field(82023; "Max Enrollment"; Integer)
        {
            Caption = 'Max Enrollment';
            ToolTip = 'Specifies the maximum number of participants allowed to enroll in this program.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
    }
}
