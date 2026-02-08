namespace Nubimancy.MultiHabitat.Education;

enum 58009 SessionStatus
{
    Extensible = true;
    Caption = 'Session Status';

    value(0; Scheduled)
    {
        Caption = 'Scheduled';
    }
    value(1; InProgress)
    {
        Caption = 'In Progress';
    }
    value(2; Completed)
    {
        Caption = 'Completed';
    }
    value(3; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
