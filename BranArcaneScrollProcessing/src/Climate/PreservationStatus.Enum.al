namespace Nubimancy.ArcaneScroll.Climate;

enum 51004 "Preservation Status"
{
    Extensible = true;
    Caption = 'Preservation Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Full")
    {
        Caption = 'Full';
    }
    value(2; "Good")
    {
        Caption = 'Good';
    }
    value(3; "Degraded")
    {
        Caption = 'Degraded';
    }
    value(4; "Critical")
    {
        Caption = 'Critical';
    }
    value(5; "Expired")
    {
        Caption = 'Expired';
    }
}
