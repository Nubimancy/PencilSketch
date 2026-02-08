namespace Nubimancy.Exhibition.Education;

/// <summary>
/// Defines types of educational programs offered.
/// </summary>
enum 82051 ProgramType
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Workshop)
    {
        Caption = 'Workshop';
    }
    value(2; Course)
    {
        Caption = 'Course';
    }
    value(3; Seminar)
    {
        Caption = 'Seminar';
    }
    value(4; FieldStudy)
    {
        Caption = 'Field Study';
    }
}
