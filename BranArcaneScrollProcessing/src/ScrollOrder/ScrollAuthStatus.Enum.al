namespace Nubimancy.ArcaneScroll.ScrollOrder;

enum 51005 "Scroll Auth. Status"
{
    Extensible = true;
    Caption = 'Scroll Authentication Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Authenticated")
    {
        Caption = 'Authenticated';
    }
    value(2; "Unauthenticated")
    {
        Caption = 'Unauthenticated';
    }
    value(3; "Pending Manual Review")
    {
        Caption = 'Pending Manual Review';
    }
    value(4; "Rejected")
    {
        Caption = 'Rejected';
    }
}
