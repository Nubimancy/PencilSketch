namespace Nubimancy.TavernNetwork.AleCuration;

enum 63005 "Recommendation Status"
{
    Extensible = true;
    Caption = 'Recommendation Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Pending)
    {
        Caption = 'Pending';
    }
    value(2; Approved)
    {
        Caption = 'Approved';
    }
    value(3; Rejected)
    {
        Caption = 'Rejected';
    }
    value(4; Applied)
    {
        Caption = 'Applied';
    }
}
