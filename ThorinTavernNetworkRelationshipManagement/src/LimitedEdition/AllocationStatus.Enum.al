namespace Nubimancy.TavernNetwork.LimitedEdition;

enum 63008 AllocationStatus
{
    Extensible = true;

    value(0; Planned)
    {
        Caption = 'Planned';
    }
    value(1; Open)
    {
        Caption = 'Open';
    }
    value(2; FullyAllocated)
    {
        Caption = 'Fully Allocated';
    }
    value(3; Released)
    {
        Caption = 'Released';
    }
    value(4; Closed)
    {
        Caption = 'Closed';
    }
}
