namespace Nubimancy.SportsBroadcasting.Promotion;

enum 55014 "Program Status"
{
    Extensible = true;
    Caption = 'Program Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Active)
    {
        Caption = 'Active';
    }
    value(2; Inactive)
    {
        Caption = 'Inactive';
    }
    value(3; Suspended)
    {
        Caption = 'Suspended';
    }
}
