namespace Nubimancy.MultiHabitat.Research;

enum 58008 ResearchProjectStatus
{
    Extensible = true;
    Caption = 'Research Project Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Proposed)
    {
        Caption = 'Proposed';
    }
    value(2; Active)
    {
        Caption = 'Active';
    }
    value(3; OnHold)
    {
        Caption = 'On Hold';
    }
    value(4; Completed)
    {
        Caption = 'Completed';
    }
    value(5; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
