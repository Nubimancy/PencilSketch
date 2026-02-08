namespace Nubimancy.Exhibition.Education;

enum 82040 ProgramSessionStatus
{
    Extensible = true;
    Caption = 'Program Session Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Scheduled)
    {
        Caption = 'Scheduled';
    }
    value(2; InProgress)
    {
        Caption = 'In Progress';
    }
    value(3; Completed)
    {
        Caption = 'Completed';
    }
    value(4; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
