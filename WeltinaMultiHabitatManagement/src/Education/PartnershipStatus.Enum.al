namespace Nubimancy.MultiHabitat.Education;

enum 58003 PartnershipStatus
{
    Extensible = true;
    Caption = 'Partnership Status';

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
    value(5; Terminated)
    {
        Caption = 'Terminated';
    }
}
