namespace Nubimancy.SportsBroadcasting.Enums;

enum 55052 "Campaign Status"
{
    Extensible = true;
    Caption = 'Campaign Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Planning)
    {
        Caption = 'Planning';
    }
    value(2; "Pending Validation")
    {
        Caption = 'Pending Validation';
    }
    value(3; Approved)
    {
        Caption = 'Approved';
    }
    value(4; Active)
    {
        Caption = 'Active';
    }
    value(5; Paused)
    {
        Caption = 'Paused';
    }
    value(6; Completed)
    {
        Caption = 'Completed';
    }
    value(7; Rejected)
    {
        Caption = 'Rejected';
    }
}
