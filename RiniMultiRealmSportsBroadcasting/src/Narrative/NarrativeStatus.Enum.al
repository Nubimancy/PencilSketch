namespace Nubimancy.SportsBroadcasting.Narrative;

enum 55031 "Narrative Status"
{
    Extensible = true;
    Caption = 'Narrative Status';

    value(0; Draft)
    {
        Caption = 'Draft';
    }
    value(1; Active)
    {
        Caption = 'Active';
    }
    value(2; Trending)
    {
        Caption = 'Trending';
    }
    value(3; Resolved)
    {
        Caption = 'Resolved';
    }
    value(4; Archived)
    {
        Caption = 'Archived';
    }
}
