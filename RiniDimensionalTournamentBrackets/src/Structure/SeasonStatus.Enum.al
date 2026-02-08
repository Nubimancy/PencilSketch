namespace Nubimancy.Tournament.Structure;

enum 53020 SeasonStatus
{
    Extensible = true;
    Caption = 'Season Status';

    value(0; Upcoming)
    {
        Caption = 'Upcoming';
    }
    value(1; Active)
    {
        Caption = 'Active';
    }
    value(2; Completed)
    {
        Caption = 'Completed';
    }
    value(3; Archived)
    {
        Caption = 'Archived';
    }
}
