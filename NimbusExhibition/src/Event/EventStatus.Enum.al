namespace Nubimancy.Exhibition.Event;

enum 82000 EventStatus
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
    value(2; Open)
    {
        Caption = 'Open';
    }
    value(3; Active)
    {
        Caption = 'Active';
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
