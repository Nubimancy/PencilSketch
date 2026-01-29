namespace Nubimancy.Exhibition.Event;

enum 82002 ProjectStatus
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Planning)
    {
        Caption = 'Planning';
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
