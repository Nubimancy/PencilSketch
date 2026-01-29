namespace Nubimancy.MultiHabitat.Warden;

enum 58001 "Mission Status"
{
    Extensible = true;
    Caption = 'Mission Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Planned)
    {
        Caption = 'Planned';
    }
    value(2; Briefed)
    {
        Caption = 'Briefed';
    }
    value(3; InProgress)
    {
        Caption = 'In Progress';
    }
    value(4; Completed)
    {
        Caption = 'Completed';
    }
    value(5; Aborted)
    {
        Caption = 'Aborted';
    }
}
