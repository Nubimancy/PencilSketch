namespace Nubimancy.CommunityEvent.Event;

using Nubimancy.CommunityEvent.Event;

enum 64002 EventSupplyStatus
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Contracted")
    {
        Caption = 'Contracted';
    }
    value(2; "Planned")
    {
        Caption = 'Planned';
    }
    value(3; "Staged")
    {
        Caption = 'Staged';
    }
    value(4; "Delivered")
    {
        Caption = 'Delivered';
    }
    value(5; "Settled")
    {
        Caption = 'Settled';
    }
}
