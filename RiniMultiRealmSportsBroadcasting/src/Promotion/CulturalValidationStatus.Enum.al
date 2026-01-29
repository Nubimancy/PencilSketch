namespace Nubimancy.SportsBroadcasting.Promotion;

enum 55012 "Cultural Validation Status"
{
    Extensible = true;
    Caption = 'Cultural Validation Status';

    value(0; "Not Validated")
    {
        Caption = 'Not Validated';
    }
    value(1; Passed)
    {
        Caption = 'Passed';
    }
    value(2; "Passed with Warnings")
    {
        Caption = 'Passed with Warnings';
    }
    value(3; Failed)
    {
        Caption = 'Failed';
    }
    value(4; "Requires City-Specific Content")
    {
        Caption = 'Requires City-Specific Content';
    }
}
