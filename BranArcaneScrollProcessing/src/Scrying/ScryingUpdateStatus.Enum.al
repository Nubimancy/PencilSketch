namespace Nubimancy.ArcaneScroll.Scrying;

enum 51007 "Scrying Update Status"
{
    Extensible = true;
    Caption = 'Scrying Update Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Pending")
    {
        Caption = 'Pending';
    }
    value(2; "Auto-Approved")
    {
        Caption = 'Auto-Approved';
    }
    value(3; "Manual Review")
    {
        Caption = 'Manual Review';
    }
    value(4; "Applied")
    {
        Caption = 'Applied';
    }
    value(5; "Rejected")
    {
        Caption = 'Rejected';
    }
}
