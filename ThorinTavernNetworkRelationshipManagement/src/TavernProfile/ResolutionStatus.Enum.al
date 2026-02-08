namespace Nubimancy.TavernNetwork.TavernProfile;

enum 63001 "Resolution Status"
{
    Extensible = true;

    value(0; Open)
    {
        Caption = 'Open';
    }
    value(1; InProgress)
    {
        Caption = 'In Progress';
    }
    value(2; Resolved)
    {
        Caption = 'Resolved';
    }
    value(3; Closed)
    {
        Caption = 'Closed';
    }
}
