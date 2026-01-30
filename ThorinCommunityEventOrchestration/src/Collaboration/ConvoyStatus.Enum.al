namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;

enum 64001 ConvoyStatus
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Proposed")
    {
        Caption = 'Proposed';
    }
    value(2; "Confirmed")
    {
        Caption = 'Confirmed';
    }
    value(3; "InTransit")
    {
        Caption = 'In Transit';
    }
    value(4; "Completed")
    {
        Caption = 'Completed';
    }
    value(5; "Cancelled")
    {
        Caption = 'Cancelled';
    }
}
