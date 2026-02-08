namespace Nubimancy.MultiHabitat.Warden;

enum 58005 PerformanceOutcome
{
    Extensible = true;
    Caption = 'Performance Outcome';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Successful)
    {
        Caption = 'Successful';
    }
    value(2; PartialSuccess)
    {
        Caption = 'Partial Success';
    }
    value(3; Failed)
    {
        Caption = 'Failed';
    }
    value(4; Aborted)
    {
        Caption = 'Aborted';
    }
}
