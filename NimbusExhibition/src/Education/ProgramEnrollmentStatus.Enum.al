namespace Nubimancy.Exhibition.Education;

enum 82041 ProgramEnrollmentStatus
{
    Extensible = true;
    Caption = 'Program Enrollment Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Enrolled)
    {
        Caption = 'Enrolled';
    }
    value(2; Attended)
    {
        Caption = 'Attended';
    }
    value(3; Completed)
    {
        Caption = 'Completed';
    }
    value(4; Withdrawn)
    {
        Caption = 'Withdrawn';
    }
}
