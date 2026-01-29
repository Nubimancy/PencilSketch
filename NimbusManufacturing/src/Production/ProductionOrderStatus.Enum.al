namespace Nubimancy.Manufacturing.Production;

enum 83000 "Production Order Status"
{
    Caption = 'Production Order Status';
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Planned)
    {
        Caption = 'Planned';
    }
    value(2; Released)
    {
        Caption = 'Released';
    }
    value(3; InProgress)
    {
        Caption = 'In Progress';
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
